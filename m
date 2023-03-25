From: "Damien Cassou" <damien@cassou.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] woob: 3.3.1->3.4
Date: Sat, 25 Mar 2023 16:39:50 +0000
Message-ID: <223093.patch.7a2277b9e4a1@nixpkgs.nixlore.dev>
In-Reply-To: <223093@nixpkgs.nixlore.dev>
References: <223093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223093/commits/7a2277b9e4a158aaebb40bb69ce6e9c41b194780
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.com/woob/woob/-/releases/3.4
---
 pkgs/development/python-modules/woob/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/woob/default.nix b/pkgs/development/python-modules/woob/default.nix
index 53a1b877c05d..4d90e4e17e42 100644
--- a/pkgs/development/python-modules/woob/default.nix
+++ b/pkgs/development/python-modules/woob/default.nix
@@ -16,6 +16,7 @@
 , nose
 , packaging
 , pdfminer-six
+, pdm-pep517
 , pillow
 , prettytable
 , pyqt5
@@ -32,8 +33,8 @@
 
 buildPythonPackage rec {
   pname = "woob";
-  version = "3.3.1";
-  format = "setuptools";
+  version = "3.4";
+  format = "pyproject";
 
   disabled = pythonOlder "3.7";
 
@@ -41,12 +42,13 @@ buildPythonPackage rec {
     owner = "woob";
     repo = pname;
     rev = version;
-    hash = "sha256-aPkMfPRDjPfHIlGDEvorGwk09yQuEWwOkJJUST0vLAs=";
+    hash = "sha256-qVE1FQK3+jBKIHW+s1iNZwy8Srb2kQhWNTlZyzc1/jE=";
   };
 
   nativeBuildInputs = [
     packaging
     pyqt5
+    pdm-pep517
   ];
 
   propagatedBuildInputs = [
