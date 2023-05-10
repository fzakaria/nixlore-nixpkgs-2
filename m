From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.simpful: 2.10.0 -> 2.11.0
Date: Wed, 10 May 2023 05:45:14 +0000
Message-ID: <231010.patch.f0c9a43033f7@nixpkgs.nixlore.dev>
In-Reply-To: <231010@nixpkgs.nixlore.dev>
References: <231010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231010/commits/f0c9a43033f7e285091a3433f1d0cff06dac6928
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/aresio/simpful/releases/tag/2.11.0
---
 pkgs/development/python-modules/simpful/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/simpful/default.nix b/pkgs/development/python-modules/simpful/default.nix
index ae266bb165d2..ab075702dae0 100644
--- a/pkgs/development/python-modules/simpful/default.nix
+++ b/pkgs/development/python-modules/simpful/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "simpful";
-  version = "2.10.0";
+  version = "2.11.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     owner = "aresio";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-vT7Y/6bD+txEVEw/zelMogQ0V7BIHHRitrC1COByzhY=";
+    hash = "sha256-1CU/Iz83CKRx7dsOTGfdJm98TUfc2kxCHKIEUXP36HQ=";
   };
 
   propagatedBuildInputs = [
