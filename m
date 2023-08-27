From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.json-tricks: 3.17.2 -> 3.17.3
Date: Sun, 27 Aug 2023 16:27:26 +0000
Message-ID: <251804.patch.c0d989e039da@nixpkgs.nixlore.dev>
In-Reply-To: <251804@nixpkgs.nixlore.dev>
References: <251804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251804/commits/c0d989e039dafa1c4a2a2d45945f12b22c78d6cf
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mverleg/pyjson_tricks/compare/refs/tags/v3.17.2...v3.17.3
---
 pkgs/development/python-modules/json-tricks/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/json-tricks/default.nix b/pkgs/development/python-modules/json-tricks/default.nix
index f6f0ddf77cba1..b75020c0e5bfb 100644
--- a/pkgs/development/python-modules/json-tricks/default.nix
+++ b/pkgs/development/python-modules/json-tricks/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "json-tricks";
-  version = "3.17.2";
+  version = "3.17.3";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "mverleg";
     repo = "pyjson_tricks";
     rev = "refs/tags/v${version}";
-    hash = "sha256-7AT4h+f3FDTITfVZyLTimZlDGuAxKwe0kFYBEFGv51s=";
+    hash = "sha256-xddMc4PvVI+mqB3eeVqECZmdeSKAURsdbOnUAXahqM0=";
   };
 
   nativeCheckInputs = [
