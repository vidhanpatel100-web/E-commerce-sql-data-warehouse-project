-- ===============================================================================
-- Script Name : bronze.ecommerce_load_bronze.sql
-- Description : Stored procedure to load raw Olist E-commerce CSV files 
--               into the Bronze (Raw) layer.
-- Layer       : Bronze
-- Target DB   : Data Warehouse / Data Lakehouse
-- ===============================================================================

CREATE OR ALTER PROCEDURE bronze.ecommerce_load_bronze
    @file_path_base NVARCHAR(500) = 'E:\E-commerce data\archive\' -- Default base directory path
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE 
        @start_time DATETIME, 
        @end_time DATETIME,
        @batch_start_time DATETIME, 
        @batch_end_time DATETIME,
        @sql_cmd NVARCHAR(MAX);

    BEGIN TRY
        SET @batch_start_time = GETDATE();

        PRINT '==================================================';
        PRINT 'Loading Bronze Layer';
        PRINT '==================================================';

        -------------------------------------------------------------------
        -- 1. Ingest Customers Dataset
        -------------------------------------------------------------------
        SET @start_time = GETDATE();
        PRINT '>> Truncating Table: bronze.arc_cust_info';
        TRUNCATE TABLE bronze.arc_cust_info;

        PRINT '>> Inserting Table: bronze.arc_cust_info';
        SET @sql_cmd = N'
            BULK INSERT bronze.arc_cust_info
            FROM ''' + @file_path_base + N'olist_customers_dataset.csv''
            WITH (
                FIRSTROW = 2,
                FORMAT = ''CSV'',
                FIELDTERMINATOR = '','',
                FIELDQUOTE = ''"'',
                ROWTERMINATOR = ''0x0a'',
                TABLOCK
            );';
        EXEC sp_executesql @sql_cmd;

        SET @end_time = GETDATE();
        PRINT '>> Load Duration: ' + CAST(DATEDIFF(SECOND, @start_time, @end_time) AS VARCHAR) + ' sec';
        PRINT '>> -----------------------------------------------';


        -------------------------------------------------------------------
        -- 2. Ingest Geolocation Dataset
        -------------------------------------------------------------------
        SET @start_time = GETDATE();
        PRINT '>> Truncating Table: bronze.arc_geoloc_info';
        TRUNCATE TABLE bronze.arc_geoloc_info;

        PRINT '>> Inserting Table: bronze.arc_geoloc_info';
        SET @sql_cmd = N'
            BULK INSERT bronze.arc_geoloc_info
            FROM ''' + @file_path_base + N'olist_geolocation_dataset.csv''
            WITH (
                FIRSTROW = 2,
                FORMAT = ''CSV'',
                FIELDTERMINATOR = '','',
                FIELDQUOTE = ''"'',
                ROWTERMINATOR = ''0x0a'',
                TABLOCK
            );';
        EXEC sp_executesql @sql_cmd;

        SET @end_time = GETDATE();
        PRINT '>> Load Duration: ' + CAST(DATEDIFF(SECOND, @start_time, @end_time) AS VARCHAR) + ' sec';
        PRINT '>> -----------------------------------------------';


        -------------------------------------------------------------------
        -- 3. Ingest Orders Dataset
        -------------------------------------------------------------------
        SET @start_time = GETDATE();
        PRINT '>> Truncating Table: bronze.arc_ord_info';
        TRUNCATE TABLE bronze.arc_ord_info;

        PRINT '>> Inserting Table: bronze.arc_ord_info';
        SET @sql_cmd = N'
            BULK INSERT bronze.arc_ord_info
            FROM ''' + @file_path_base + N'olist_orders_dataset.csv''
            WITH (
                FIRSTROW = 2,
                FORMAT = ''CSV'',
                FIELDTERMINATOR = '','',
                FIELDQUOTE = ''"'',
                ROWTERMINATOR = ''0x0a'',
                TABLOCK
            );';
        EXEC sp_executesql @sql_cmd;

        SET @end_time = GETDATE();
        PRINT '>> Load Duration: ' + CAST(DATEDIFF(SECOND, @start_time, @end_time) AS VARCHAR) + ' sec';
        PRINT '>> -----------------------------------------------';


        -------------------------------------------------------------------
        -- 4. Ingest Order Items Dataset
        -------------------------------------------------------------------
        SET @start_time = GETDATE();
        PRINT '>> Truncating Table: bronze.arc_ord_item_info';
        TRUNCATE TABLE bronze.arc_ord_item_info;

        PRINT '>> Inserting Table: bronze.arc_ord_item_info';
        SET @sql_cmd = N'
            BULK INSERT bronze.arc_ord_item_info
            FROM ''' + @file_path_base + N'olist_order_items_dataset.csv''
            WITH (
                FIRSTROW = 2,
                FORMAT = ''CSV'',
                FIELDTERMINATOR = '','',
                FIELDQUOTE = ''"'',
                ROWTERMINATOR = ''0x0a'',
                TABLOCK
            );';
        EXEC sp_executesql @sql_cmd;

        SET @end_time = GETDATE();
        PRINT '>> Load Duration: ' + CAST(DATEDIFF(SECOND, @start_time, @end_time) AS VARCHAR) + ' sec';
        PRINT '>> -----------------------------------------------';


        -------------------------------------------------------------------
        -- 5. Ingest Order Payments Dataset
        -------------------------------------------------------------------
        SET @start_time = GETDATE();
        PRINT '>> Truncating Table: bronze.arc_ord_payment_info';
        TRUNCATE TABLE bronze.arc_ord_payment_info;

        PRINT '>> Inserting Table: bronze.arc_ord_payment_info';
        SET @sql_cmd = N'
            BULK INSERT bronze.arc_ord_payment_info
            FROM ''' + @file_path_base + N'olist_order_payments_dataset.csv''
            WITH (
                FIRSTROW = 2,
                FORMAT = ''CSV'',
                FIELDTERMINATOR = '','',
                FIELDQUOTE = ''"'',
                ROWTERMINATOR = ''0x0a'',
                TABLOCK
            );';
        EXEC sp_executesql @sql_cmd;

        SET @end_time = GETDATE();
        PRINT '>> Load Duration: ' + CAST(DATEDIFF(SECOND, @start_time, @end_time) AS VARCHAR) + ' sec';
        PRINT '>> -----------------------------------------------';


        -------------------------------------------------------------------
        -- 6. Ingest Order Reviews Dataset (Manual / Custom step)
        -------------------------------------------------------------------
        SET @start_time = GETDATE();
        PRINT '>> Note: Review Dataset pre-processed manually due to unclosed text qualifiers & line breaks.';
        SET @end_time = GETDATE();
        PRINT '>> Load Duration: ' + CAST(DATEDIFF(SECOND, @start_time, @end_time) AS VARCHAR) + ' sec';
        PRINT '>> -----------------------------------------------';


        -------------------------------------------------------------------
        -- 7. Ingest Products Catalog Dataset
        -------------------------------------------------------------------
        SET @start_time = GETDATE();
        PRINT '>> Truncating Table: bronze.arc_prduct_info';
        TRUNCATE TABLE bronze.arc_prduct_info;

        PRINT '>> Inserting Table: bronze.arc_prduct_info';
        SET @sql_cmd = N'
            BULK INSERT bronze.arc_prduct_info
            FROM ''' + @file_path_base + N'olist_products_dataset.csv''
            WITH (
                FIRSTROW = 2,
                FORMAT = ''CSV'',
                FIELDTERMINATOR = '','',
                FIELDQUOTE = ''"'',
                ROWTERMINATOR = ''0x0a'',
                TABLOCK
            );';
        EXEC sp_executesql @sql_cmd;

        SET @end_time = GETDATE();
        PRINT '>> Load Duration: ' + CAST(DATEDIFF(SECOND, @start_time, @end_time) AS VARCHAR) + ' sec';
        PRINT '>> -----------------------------------------------';


        -------------------------------------------------------------------
        -- 8. Ingest Sellers Merchant Dataset
        -------------------------------------------------------------------
        SET @start_time = GETDATE();
        PRINT '>> Truncating Table: bronze.arc_seler_info';
        TRUNCATE TABLE bronze.arc_seler_info;

        PRINT '>> Inserting Table: bronze.arc_seler_info';
        SET @sql_cmd = N'
            BULK INSERT bronze.arc_seler_info
            FROM ''' + @file_path_base + N'olist_sellers_dataset.csv''
            WITH (
                FIRSTROW = 2,
                FORMAT = ''CSV'',
                FIELDTERMINATOR = '','',
                FIELDQUOTE = ''"'',
                ROWTERMINATOR = ''0x0a'',
                TABLOCK
            );';
        EXEC sp_executesql @sql_cmd;

        SET @end_time = GETDATE();
        PRINT '>> Load Duration: ' + CAST(DATEDIFF(SECOND, @start_time, @end_time) AS VARCHAR) + 'sec';
        PRINT '>> -----------------------------------------------';


        -------------------------------------------------------------------
        -- 9. Ingest Product Category Translation Map
        -------------------------------------------------------------------
        SET @start_time = GETDATE();
        PRINT '>> Truncating Table: bronze.arc_prdt_ctr_nme_info';
        TRUNCATE TABLE bronze.arc_prdt_ctr_nme_info;

        PRINT '>> Inserting Table: bronze.arc_prdt_ctr_nme_info';
        SET @sql_cmd = N'
            BULK INSERT bronze.arc_prdt_ctr_nme_info
            FROM ''' + @file_path_base + N'product_category_name_translation.csv''
            WITH (
                FIRSTROW = 2,
                FORMAT = ''CSV'',
                FIELDTERMINATOR = '','',
                FIELDQUOTE = ''"'',
                ROWTERMINATOR = ''0x0a'',
                TABLOCK
            );';
        EXEC sp_executesql @sql_cmd;

        SET @end_time = GETDATE();
        PRINT '>> Load Duration: ' + CAST(DATEDIFF(SECOND, @start_time, @end_time) AS VARCHAR) + ' sec';
        PRINT '>> -----------------------------------------------';


        -------------------------------------------------------------------
        -- Summary Batch Metrics
        -------------------------------------------------------------------
        SET @batch_end_time = GETDATE();
        PRINT '==================================================';
        PRINT 'Loading Bronze Layer Completed Successfully';
        PRINT '   -- Total Load Duration: ' + CAST(DATEDIFF(SECOND, @batch_start_time, @batch_end_time) AS VARCHAR) + ' sec';
        PRINT '==================================================';

    END TRY
    BEGIN CATCH 
        PRINT '==================================================';
        PRINT 'ERROR OCCURRED DURING BRONZE LAYER LOAD';
        PRINT 'Error Number: ' + CAST(ERROR_NUMBER() AS VARCHAR);
        PRINT 'Error Message: ' + ERROR_MESSAGE();
        PRINT '==================================================';

        -- Re-throw error so external orchestrators are notified of failure
        THROW;
    END CATCH
END;
GO
