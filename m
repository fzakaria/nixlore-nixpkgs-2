From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python311Packages.aioesphomeapi: 14.1.1 -> 15.0.0
Date: Fri, 09 Jun 2023 08:46:39 +0000
Message-ID: <236811.patch.64d02c433ee2@nixpkgs.nixlore.dev>
In-Reply-To: <236811@nixpkgs.nixlore.dev>
References: <236811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236811/commits/64d02c433ee2fce21e9defb79f7aae32b4014bf0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/esphome/aioesphomeapi/compare/refs/tags/v14.1.1...v15.0.0

Changelog: https://github.com/esphome/aioesphomeapi/releases/tag/v15.0.0
---
 pkgs/development/python-modules/aioesphomeapi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioesphomeapi/default.nix b/pkgs/development/python-modules/aioesphomeapi/default.nix
index e0b9e88f389c..aac3aaca8f05 100644
--- a/pkgs/development/python-modules/aioesphomeapi/default.nix
+++ b/pkgs/development/python-modules/aioesphomeapi/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "aioesphomeapi";
-  version = "14.1.1";
+  version = "15.0.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.9";
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     owner = "esphome";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-v91nIMO4Ctp7csx/sHw16SF02dp9kV//kpjRJP5/mu4=";
+    hash = "sha256-OHA3z21xrVQZCsjzTvB3j1w2CiZUeiaKB85M6P/x6F4=";
   };
 
   propagatedBuildInputs = [
