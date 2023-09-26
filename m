From: "Rob" <86313040+robert-manchester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/22] expand tabs
Date: Tue, 26 Sep 2023 13:52:30 +0000
Message-ID: <257452.patch.12678720a519@nixpkgs.nixlore.dev>
In-Reply-To: <257452@nixpkgs.nixlore.dev>
References: <257452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257452/commits/12678720a519272d5a15da7f97449cb7d3094d55
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/duckdb/default.nix | 34 +++++++++----------
 1 file changed, 17 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/libraries/duckdb/default.nix b/pkgs/development/libraries/duckdb/default.nix
index 127f77b1a7b5..80a110562e48 100644
--- a/pkgs/development/libraries/duckdb/default.nix
+++ b/pkgs/development/libraries/duckdb/default.nix
@@ -53,23 +53,23 @@ stdenv.mkDerivation rec {
   installCheckPhase =
     let
       excludes = map (pattern: "exclude:'${pattern}'") [
-	"test/fuzzer/pedro/buffer_manager_out_of_memory.test"
-	"test/sql/copy/csv/parallel/csv_parallel_httpfs.test"
-	"test/sql/copy/csv/parallel/test_parallel_csv.test"
-	"test/sql/copy/csv/test_csv_httpfs_prepared.test"
-	"test/sql/copy/csv/test_csv_httpfs.test"
-	"test/sql/copy/csv/test_csv_remote.test"
-	"test/sql/copy/parquet/delta_byte_array_length_mismatch.test"
-	"test/sql/copy/parquet/delta_byte_array_multiple_pages.test"
-	"test/sql/copy/parquet/parquet_5968.test"
-	"test/sql/copy/parquet/snowflake_lineitem.test"
-	"test/sql/copy/parquet/test_parquet_force_download.test"
-	"test/sql/copy/parquet/test_parquet_remote_foreign_files.test"
-	"test/sql/copy/parquet/test_parquet_remote.test"
-	"test/sql/json/table/read_json_objects.test"
-	"test/sql/json/table/read_json.test"
-	"test/sql/settings/test_disabled_file_system_httpfs.test"
-	"test/sql/storage/compression/bitpacking/bitpacking_size_calculation.test"
+        "test/fuzzer/pedro/buffer_manager_out_of_memory.test"
+        "test/sql/copy/csv/parallel/csv_parallel_httpfs.test"
+        "test/sql/copy/csv/parallel/test_parallel_csv.test"
+        "test/sql/copy/csv/test_csv_httpfs_prepared.test"
+        "test/sql/copy/csv/test_csv_httpfs.test"
+        "test/sql/copy/csv/test_csv_remote.test"
+        "test/sql/copy/parquet/delta_byte_array_length_mismatch.test"
+        "test/sql/copy/parquet/delta_byte_array_multiple_pages.test"
+        "test/sql/copy/parquet/parquet_5968.test"
+        "test/sql/copy/parquet/snowflake_lineitem.test"
+        "test/sql/copy/parquet/test_parquet_force_download.test"
+        "test/sql/copy/parquet/test_parquet_remote_foreign_files.test"
+        "test/sql/copy/parquet/test_parquet_remote.test"
+        "test/sql/json/table/read_json_objects.test"
+        "test/sql/json/table/read_json.test"
+        "test/sql/settings/test_disabled_file_system_httpfs.test"
+        "test/sql/storage/compression/bitpacking/bitpacking_size_calculation.test"
 
         # these are only hidden if no filters are passed in
         "[!hide]"
