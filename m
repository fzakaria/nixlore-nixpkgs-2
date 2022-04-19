From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.werkzeug: 2.1.0 -> 2.1.1
Date: Tue, 19 Apr 2022 22:47:46 +0000
Message-ID: <169368.patch.904c823e2af2@nixpkgs.nixlore.dev>
In-Reply-To: <169368@nixpkgs.nixlore.dev>
References: <169368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169368/commits/904c823e2af2f60489e3f737f6abe5205da76d35
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://werkzeug.palletsprojects.com/en/2.1.x/changes/#version-2-1-1
---
 pkgs/development/python-modules/werkzeug/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/werkzeug/default.nix b/pkgs/development/python-modules/werkzeug/default.nix
index f961d0359db4..cf3b57543aeb 100644
--- a/pkgs/development/python-modules/werkzeug/default.nix
+++ b/pkgs/development/python-modules/werkzeug/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "werkzeug";
-  version = "2.1.0";
+  version = "2.1.1";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -21,7 +21,7 @@ buildPythonPackage rec {
   src = fetchPypi {
     pname = "Werkzeug";
     inherit version;
-    sha256 = "sha256-m1VGaj6Z4TsfBoamYRfTm9qFqZIWbgp5rt/PNYYyj3o=";
+    sha256 = "sha256-+OiaIK6rvoqJPCSkYdPuXa0hI7BcxqvXPO7QHTnDrnQ=";
   };
 
   propagatedBuildInputs = lib.optionals (!stdenv.isDarwin) [
