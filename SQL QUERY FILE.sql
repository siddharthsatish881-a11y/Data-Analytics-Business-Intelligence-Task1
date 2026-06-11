CREATE DATABASE superstore_db;
USE superstore_db;
SHOW TABLES;
SELECT COUNT(*) AS Total_Rows
FROM sales;
SELECT *
FROM sales
LIMIT 10;

SELECT ROUND(SUM(Sales),2) AS Total_Sales
FROM sales;

SELECT ROUND(SUM(Profit),2) AS Total_Profit
FROM sales;

SELECT SUM(Quantity) AS Total_Quantity
FROM sales;

SELECT ROUND(SUM(Sales)/COUNT(DISTINCT 'Order ID'),2) AS Average_Order_Value
FROM sales;

SELECT Region,
ROUND(SUM(Sales),2) AS Total_Sales
FROM sales
GROUP BY Region
ORDER BY Total_Sales DESC;

SELECT Category,
ROUND(SUM(Profit),2) AS Total_Profit
FROM sales
GROUP BY Category
ORDER BY Total_Profit DESC;

SELECT MONTHNAME('Order Date') AS Month,
ROUND(SUM(Sales),2) AS Total_Sales
FROM sales
GROUP BY MONTH('Order Date'), MONTHNAME('Order Date')
ORDER BY Total_Sales DESC;


SELECT `Customer Name`,
ROUND(SUM(Sales),2) AS Total_Sales
FROM sales
GROUP BY `Customer Name`
ORDER BY Total_Sales DESC
LIMIT 10;

SELECT 'Product Name',
ROUND(SUM(Sales),2) AS Total_Sales
FROM sales
GROUP BY 'Product Name'
ORDER BY Total_Sales DESC
LIMIT 5;

SELECT Discount,
ROUND(AVG(Profit),2) AS Avg_Profit
FROM sales
GROUP BY Discount
ORDER BY Discount;