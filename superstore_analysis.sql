
-- Superstore Sales Analysis
-- Tool: SQLite

-- 1. Total records
SELECT COUNT(*) FROM Superstore;

-- 2. Total orders
SELECT COUNT(DISTINCT "Order ID") AS Total_Orders
FROM Superstore;

-- 3. Total sales and profit
SELECT SUM(Sales) AS Total_Sales,
       SUM(Profit) AS Total_Profit
FROM Superstore;

-- 4. Average sales
SELECT ROUND(AVG(Sales), 2) AS Average_Sales
FROM Superstore;

-- 5. Highest sales
SELECT MAX(Sales) AS Highest_Sales
FROM Superstore;

-- 6. Lowest sales
SELECT MIN(Sales) AS Lowest_Sales
FROM Superstore;

-- 7. Sales by category
SELECT Category, ROUND(SUM(Sales), 2) AS Total_Sales
FROM Superstore
GROUP BY Category
ORDER BY Total_Sales DESC;

-- 8. Profit by category
SELECT Category, ROUND(SUM(Profit), 2) AS Total_Profit
FROM Superstore
GROUP BY Category
ORDER BY Total_Profit DESC;

-- 9. Sales by region
SELECT Region, ROUND(SUM(Sales), 2) AS Total_Sales
FROM Superstore
GROUP BY Region
ORDER BY Total_Sales DESC;

-- 10. Sales by sub-category
-- 10. Sales by sub-category
SELECT
    "Sub-Category",
    ROUND(SUM(Sales), 2) AS Total_Sales
FROM Superstore
GROUP BY "Sub-Category"
ORDER BY Total_Sales DESC;
