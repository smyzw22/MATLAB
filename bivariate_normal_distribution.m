clear; clc; close all;

% 1. 设置 5 个参数
muX   = 0;     % X均值
muY   = 0;     % Y均值
sigmaX= 1;     % X标准差
sigmaY= 1;     % Y标准差
rho   = 0.5;   % 相关系数

% 2. 生成网格
x = linspace(-4,4,100);
y = linspace(-4,4,100);
[X,Y] = meshgrid(x,y);

% 3. 双变量正态PDF公式
Sigma11 = sigmaX^2;
Sigma22 = sigmaY^2;
Sigma12 = rho*sigmaX*sigmaY;
detSig  = Sigma11*Sigma22 - Sigma12^2;

Z = zeros(size(X));
for i = 1:size(X,1)
    for j = 1:size(X,2)
        dx = X(i,j)-muX;
        dy = Y(i,j)-muY;
        quad = (dx^2 * Sigma22 + dy^2 * Sigma11 - 2*dx*dy*Sigma12) / detSig;
        Z(i,j) = 1/(2*pi*sqrt(detSig)) * exp( -quad/2 );
    end
end

% 图1：三维曲面（倒扣钟形
figure('Name','双变量正态 3D曲面');
surf(X,Y,Z);
shading interp;
xlabel('X'); ylabel('Y'); zlabel('f(x,y)');
title('二维正态分布 概率密度曲面');
colorbar; grid on;

% 图2：等高线（椭圆轮廓）
figure('Name','双变量正态 等高线');
contour(X,Y,Z,20);
xlabel('X'); ylabel('Y');
title('二维正态 等高线（椭圆） \rho = ',num2str(rho));
axis equal; grid on;
colorbar;