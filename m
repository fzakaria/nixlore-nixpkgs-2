From: =?utf-8?q?Kristoffer_F=C3=B8llesdal?= <kfollesdal@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.databricks-connect_9: init at 9.1.3
Date: Tue, 16 Nov 2021 14:32:12 +0000
Message-ID: <146250.patch.dfed2c67b0cc@nixpkgs.nixlore.dev>
In-Reply-To: <146250@nixpkgs.nixlore.dev>
References: <146250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146250/commits/dfed2c67b0ccf518eefcf54ec89ad8ecd052ff69
X-GitHub-Login: kfollesdal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d89d5a14a808..cefe31f4b770 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1910,6 +1910,10 @@ in {
 
   databricks-connect = (callPackage ../development/python-modules/databricks-connect { }).databricks-connect_9;
 
+  inherit (callPackage ../development/python-modules/databricks-connect { })
+    databricks-connect_9
+  ;
+
   dataclasses = callPackage ../development/python-modules/dataclasses { };
 
   dataclasses-json = callPackage ../development/python-modules/dataclasses-json { };
