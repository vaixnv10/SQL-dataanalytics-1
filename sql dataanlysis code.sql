CREATE DATABASE DataAnalyticsProject;
USE DataAnalyticsProject;
CREATE TABLE Orders (
    OrderID VARCHAR(20),
    Date DATE,
    CustomerID VARCHAR(20),
    Product VARCHAR(50),
    Quantity INT,
    UnitPrice DECIMAL(10,2),
    ShippingAddress VARCHAR(100),
    PaymentMethod VARCHAR(30),
    OrderStatus VARCHAR(30),
    TrackingNumber VARCHAR(30),
    ItemsInCart INT,
    CouponCode VARCHAR(30),
    ReferralSource VARCHAR(30),
    TotalPrice DECIMAL(10,2)
);
DESCRIBE Orders;
show databases;
SELECT * FROM Orders;
SELECT COUNT(*) AS TotalOrders
FROM Orders;
SELECT Product, Quantity, TotalPrice
FROM Orders;
select *
from orders
where TotalPrice >1000;
select orderID, Product, TotalPrice
from orders
order by TotalPrice DESC;
SELECT Product,
COUNT(*) AS NumberOfOrders
FROM Orders
GROUP BY Product;
SELECT COUNT(*) AS TotalOrders
FROM Orders;
SELECT SUM(TotalPrice)
FROM Orders;
SELECT Product,
SUM(Quantity)
FROM Orders
GROUP BY Product;
SELECT Product,
AVG(UnitPrice)
FROM Orders
GROUP BY Product;
SELECT *
FROM Orders
WHERE CouponCode IS NOT NULL;
SELECT *
FROM Orders
ORDER BY TotalPrice DESC;
SELECT *
FROM Orders
ORDER BY Date DESC;
SELECT AVG(TotalPrice)
FROM Orders;
SELECT MAX(TotalPrice)
FROM Orders;
select min(totalprice)
from orders;
SELECT ReferralSource,
COUNT(*)
FROM Orders
GROUP BY ReferralSource;
SELECT OrderStatus,
COUNT(*)
FROM Orders
GROUP BY OrderStatus;
SELECT PaymentMethod,
SUM(TotalPrice)
FROM Orders
GROUP BY PaymentMethod;
SELECT Product,
SUM(TotalPrice)
FROM Orders
GROUP BY Product
HAVING SUM(TotalPrice)>20000;
SELECT *
FROM Orders
ORDER BY TotalPrice DESC
LIMIT 10;
