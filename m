From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.deal: 4.23.3 -> 4.23.4
Date: Fri, 09 Sep 2022 15:06:26 +0000
Message-ID: <190510.patch.df23d4d41671@nixpkgs.nixlore.dev>
In-Reply-To: <190510@nixpkgs.nixlore.dev>
References: <190510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190510/commits/df23d4d416717bbaad75bc9abb5fb53003f7c9a8
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 pkgs/development/python-modules/deal/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/deal/default.nix b/pkgs/development/python-modules/deal/default.nix
index b9e050187dba..a7465d57dccb 100644
--- a/pkgs/development/python-modules/deal/default.nix
+++ b/pkgs/development/python-modules/deal/default.nix
@@ -14,11 +14,12 @@
 , pygments
 , typeguard
 , urllib3
+, flake8
 }:
 
 buildPythonPackage rec {
   pname = "deal";
-  version = "4.23.3";
+  version = "4.23.4";
   format = "pyproject";
   disabled = pythonOlder "3.7";
 
@@ -26,7 +27,7 @@ buildPythonPackage rec {
     owner = "life4";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-duFxe2KSQQb7HB5KrrE32xzTb6QkQcrQssiuXLKao50=";
+    hash = "sha256-YwozwoTb1JsvrwcTntlpWpQJ9DszH2lmtuKkK8qZiG0=";
   };
 
   postPatch = ''
@@ -58,6 +59,7 @@ buildPythonPackage rec {
     hypothesis
     vaa
     urllib3
+    flake8
   ];
 
   disabledTests = [
