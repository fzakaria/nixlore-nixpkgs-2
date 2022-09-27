From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.databricks-sql-connector: fix eval
Date: Tue, 27 Sep 2022 12:28:16 +0000
Message-ID: <193171.patch.7f41db6c6f3f@nixpkgs.nixlore.dev>
In-Reply-To: <193171@nixpkgs.nixlore.dev>
References: <193171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193171/commits/7f41db6c6f3f288954a2a9647e08ce7a31784ec7
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/databricks-sql-connector/default.nix         | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/databricks-sql-connector/default.nix b/pkgs/development/python-modules/databricks-sql-connector/default.nix
index 9c16f6267d79..b9f5561ebe60 100644
--- a/pkgs/development/python-modules/databricks-sql-connector/default.nix
+++ b/pkgs/development/python-modules/databricks-sql-connector/default.nix
@@ -43,7 +43,7 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "Databricks SQL Connector for Python";
-    homepage = https://docs.databricks.com/dev-tools/python-sql-connector.html;
+    homepage = "https://docs.databricks.com/dev-tools/python-sql-connector.html";
     license = licenses.asl20;
     maintainers = with maintainers; [ harvidsen ];
   };
