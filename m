From: =?utf-8?q?Kristoffer_F=C3=B8llesdal?= <kfollesdal@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python3Packages.databricks-connect_8: init at 8.1.14
Date: Tue, 16 Nov 2021 14:32:14 +0000
Message-ID: <146250.patch.63fc10b78d6d@nixpkgs.nixlore.dev>
In-Reply-To: <146250@nixpkgs.nixlore.dev>
References: <146250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146250/commits/63fc10b78d6d23c2afa2722cccba009cba20a431
X-GitHub-Login: kfollesdal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/databricks-connect/default.nix            | 5 +++++
 pkgs/top-level/python-packages.nix                           | 1 +
 2 files changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/databricks-connect/default.nix b/pkgs/development/python-modules/databricks-connect/default.nix
index 2234736f3f61..520bcc596b48 100644
--- a/pkgs/development/python-modules/databricks-connect/default.nix
+++ b/pkgs/development/python-modules/databricks-connect/default.nix
@@ -40,6 +40,11 @@ in {
     sha256 = "sha256-JtsmcvvseJYPm/AAgKCvwvTPaxOd6srb2zHKTJVwgDQ=";
   };
 
+  databricks-connect_8 = mkDatabricks {
+    version = "8.1.14";
+    sha256 = "sha256-jxEJVaGlDkbcA9vZaah2W5STJoFT3hZwR2eyJuT+GG4=";
+  };
+
   databricks-connect_9 = mkDatabricks {
     version = "9.1.3";
     sha256 = "sha256-awA8zX6a4n2CkWSrfG9bE+QKUyVBAQae2k+deBeErX8=";
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5abb90ed86d9..49764623c7fa 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1912,6 +1912,7 @@ in {
 
   inherit (callPackage ../development/python-modules/databricks-connect { })
     databricks-connect_7
+    databricks-connect_8
     databricks-connect_9
   ;
 
