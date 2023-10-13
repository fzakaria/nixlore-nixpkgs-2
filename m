From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.aioesphomeapi: 17.0.1 -> 17.1.5
Date: Fri, 13 Oct 2023 06:54:10 +0000
Message-ID: <260830.patch.53f798925590@nixpkgs.nixlore.dev>
In-Reply-To: <260830@nixpkgs.nixlore.dev>
References: <260830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260830/commits/53f798925590d23facf379cc6c78d86b96bc4651
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/esphome/aioesphomeapi/compare/refs/tags/v17.0.1...v17.1.5

Changelog: https://github.com/esphome/aioesphomeapi/releases/tag/v17.1.5
---
 pkgs/development/python-modules/aioesphomeapi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioesphomeapi/default.nix b/pkgs/development/python-modules/aioesphomeapi/default.nix
index 1839f3d19ede..d644f04efadf 100644
--- a/pkgs/development/python-modules/aioesphomeapi/default.nix
+++ b/pkgs/development/python-modules/aioesphomeapi/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "aioesphomeapi";
-  version = "17.0.1";
+  version = "17.1.5";
   format = "setuptools";
 
   disabled = pythonOlder "3.9";
@@ -23,7 +23,7 @@ buildPythonPackage rec {
     owner = "esphome";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-CKh517bJA6enZJO3woj9jsL2hMPNfIrKhOO3vTuvyu0=";
+    hash = "sha256-b1XV4vQX1XTSC3tMAOg6x+9NeAlfO1aJOvbHARH+IQE=";
   };
 
   propagatedBuildInputs = [
