-- Total Sales, Total Profit, Avg per Order, Total Order

SELECT
	CONCAT('Rp', FORMAT(SUM(Sales)/1000000000, 2, 'id_ID'), ' M') AS Total_Sales,
    CONCAT('Rp', FORMAT(SUM(Profit)/1000000000, 2, 'id_ID'), ' M') AS Total_Profit,
    CONCAT('Rp', FORMAT((SUM(Sales)/COUNT(DISTINCT `Order ID`))/1000000, 2, 'id_ID'), ' Jt') AS Avg_per_Order,
    COUNT(DISTINCT `Order ID`) AS Total_Order
FROM transactions;


-- 1. Tren Pendapatan Bulanan

SELECT
    DATE_FORMAT(`Order Date`, '%b') AS Bulan,
    CONCAT('Rp', FORMAT(SUM(Sales)/1000000000, 2, 'id_ID'), ' M') AS Total_Pendapatan
FROM transactions
GROUP BY MONTH(`Order Date`), DATE_FORMAT(`Order Date`, '%b')
ORDER BY MONTH(`Order Date`) ASC;


-- 2. Pendapatan & Profit Margin per Kategori

SELECT 
	p.category AS Kategori,
    CONCAT('Rp', FORMAT(SUM(t.Sales)/1000000000, 2, 'id_ID'), ' M') AS Pendapatan,
    ROUND(SUM(t.Profit) * 100.0 / SUM(t.Sales), 2) AS Profit_Margin
FROM transactions t
LEFT JOIN product p ON t.`Product ID` = p.`Product ID`
GROUP BY p.category
ORDER BY SUM(t.Sales) DESC;


-- 3. Sebaran Pendapatan per Wilayah

SELECT
	r.Region AS Wilayah,
    CONCAT('Rp', FORMAT(SUM(t.Sales)/1000000000, 2, 'id_ID'), ' M') AS Pendapatan
FROM transactions t
LEFT JOIN region r ON t.`Region ID` = r.`Region ID`
GROUP BY r.Region
ORDER BY SUM(t.Sales) DESC;


-- 4. Top 10 Produk Penyumbang Pendapatan Tertinggi

SELECT
	p.`Product Name` AS Nama_Produk,
    CONCAT('Rp', FORMAT(SUM(t.Sales)/1000000000, 2, 'id_ID'), ' M') AS Pendapatan
FROM transactions t
LEFT JOIN product p ON t.`Product ID` = p.`Product ID`
GROUP BY p.`Product Name`
ORDER BY SUM(t.Sales) DESC
LIMIT 10;

