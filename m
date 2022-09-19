From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] mariadb_109: 10.9.2 -> 10.9.3
Date: Mon, 19 Sep 2022 20:07:39 +0000
Message-ID: <191960.patch.137d846cbb40@nixpkgs.nixlore.dev>
In-Reply-To: <191960@nixpkgs.nixlore.dev>
References: <191960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191960/commits/137d846cbb4095c58a69486434d0942b421a9cdf
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://mariadb.com/kb/en/mariadb-1093-release-notes/
---
 pkgs/servers/sql/mariadb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/mariadb/default.nix b/pkgs/servers/sql/mariadb/default.nix
index f118c9ab80af..4e14db2e30f3 100644
--- a/pkgs/servers/sql/mariadb/default.nix
+++ b/pkgs/servers/sql/mariadb/default.nix
@@ -267,7 +267,7 @@ in {
   };
   mariadb_109 = mariadbPackage {
     # Supported until 2023-08(?)
-    version = "10.9.2";
-    hash = "sha256-X0X/deBDlmVVqV+9uPCS5gzipsR7pZ0UTbRuE46SL0g=";
+    version = "10.9.3";
+    hash = "sha256-mh4imXL8zMgnDmM/aNP7gk2hUdz09T2h342UesqHa+4=";
   };
 }
