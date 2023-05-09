From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.pkgs.tlds: 2023050800 -> 2023050900
Date: Tue, 09 May 2023 21:13:34 +0000
Message-ID: <230957.patch.32fc746097c0@nixpkgs.nixlore.dev>
In-Reply-To: <230957@nixpkgs.nixlore.dev>
References: <230957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230957/commits/32fc746097c0e4c9ce379ee4f0be5cd0d73dcd4d
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/kichik/tlds/compare/refs/tags/2023050800...2023050900
---
 pkgs/development/python-modules/tlds/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/tlds/default.nix b/pkgs/development/python-modules/tlds/default.nix
index da7bd60f50a7..e9e71fcd5e59 100644
--- a/pkgs/development/python-modules/tlds/default.nix
+++ b/pkgs/development/python-modules/tlds/default.nix
@@ -5,14 +5,14 @@
 
 buildPythonPackage rec {
   pname = "tlds";
-  version = "2023050800";
+  version = "2023050900";
   format = "setuptools";
 
   src = fetchFromGitHub {
-    owner = "mweinelt";
-    repo = "python-tlds";
+    owner = "kichik";
+    repo = "tlds";
     rev = "refs/tags/${version}";
-    hash = "sha256-uXYRkalJGJ2o8ptvKCkMBc/U+9DpgPGxINM8w21ZIKM=";
+    hash = "sha256-Fm2cRhUb1Gsr7mrcym/JjYAeG8f3RDhUnxzYIvpxmQE=";
   };
 
   pythonImportsCheck = [
