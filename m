From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.aioesphomeapi: 13.7.0 -> 13.7.1
Date: Sat, 22 Apr 2023 13:09:06 +0000
Message-ID: <227613.patch.9d6ce8adac84@nixpkgs.nixlore.dev>
In-Reply-To: <227613@nixpkgs.nixlore.dev>
References: <227613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227613/commits/9d6ce8adac8444ee340c11df6c23e0d7946583fb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/esphome/aioesphomeapi/compare/refs/tags/v13.7.0...v13.7.1

Changelog: https://github.com/esphome/aioesphomeapi/releases/tag/v13.7.1
---
 pkgs/development/python-modules/aioesphomeapi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioesphomeapi/default.nix b/pkgs/development/python-modules/aioesphomeapi/default.nix
index 4502f4985020..13987212ade6 100644
--- a/pkgs/development/python-modules/aioesphomeapi/default.nix
+++ b/pkgs/development/python-modules/aioesphomeapi/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "aioesphomeapi";
-  version = "13.7.0";
+  version = "13.7.1";
   format = "setuptools";
 
   disabled = pythonOlder "3.9";
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     owner = "esphome";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-05UT9CsfO8onEHqnJlXNfzf1acfwiIC07ewCWBE8HPA=";
+    hash = "sha256-cSchYnbu7U9ve4QF79vMOXXQLqidiQ+OAm1Zajs9ET0=";
   };
 
   propagatedBuildInputs = [
