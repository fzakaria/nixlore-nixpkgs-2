From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python310Packages.crytic-compile: adjust input and add comment
Date: Sat, 14 Jan 2023 16:37:45 +0000
Message-ID: <210730.patch.2c6a44a598bf@nixpkgs.nixlore.dev>
In-Reply-To: <210730@nixpkgs.nixlore.dev>
References: <210730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210730/commits/2c6a44a598bfe6af95da619f6c46c571e03050ac
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/crytic-compile/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/crytic-compile/default.nix b/pkgs/development/python-modules/crytic-compile/default.nix
index c717ea22691f..5133f1642e13 100644
--- a/pkgs/development/python-modules/crytic-compile/default.nix
+++ b/pkgs/development/python-modules/crytic-compile/default.nix
@@ -3,7 +3,6 @@
 , cbor2
 , fetchFromGitHub
 , pycryptodome
-, pysha3
 , pythonOlder
 , setuptools
 }:
@@ -25,10 +24,10 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     cbor2
     pycryptodome
-    pysha3
     setuptools
   ];
 
+  # Test require network access
   doCheck = false;
 
   pythonImportsCheck = [
