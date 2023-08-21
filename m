From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fonttools: 4.38.0 -> 4.42.1
Date: Mon, 21 Aug 2023 20:31:49 +0000
Message-ID: <250611.patch.08e2628cfc46@nixpkgs.nixlore.dev>
In-Reply-To: <250611@nixpkgs.nixlore.dev>
References: <250611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250611/commits/08e2628cfc46566aa0886141de92b4aa7827c782
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: h7x4 <h7x4@nani.wtf>
---
 pkgs/development/python-modules/fonttools/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fonttools/default.nix b/pkgs/development/python-modules/fonttools/default.nix
index 845ca18e4a62f..3129203f07151 100644
--- a/pkgs/development/python-modules/fonttools/default.nix
+++ b/pkgs/development/python-modules/fonttools/default.nix
@@ -24,7 +24,7 @@
 
 buildPythonPackage rec {
   pname = "fonttools";
-  version = "4.38.0";
+  version = "4.42.1";
 
   disabled = pythonOlder "3.7";
 
@@ -32,7 +32,7 @@ buildPythonPackage rec {
     owner  = pname;
     repo   = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-cdZI2kwR3zzS6eiiXGpeHIp+kgPCPEsTOSTV60pODTM=";
+    hash = "sha256-fcFFJi9Hr0m74LwFIhhhm/bMfxepAvg4/ymU53MmsPg=";
   };
 
   nativeBuildInputs = [ setuptools-scm ];
@@ -85,6 +85,7 @@ buildPythonPackage rec {
     # avoid test which depend on fs and matplotlib
     # fs and matplotlib were removed to prevent strong cyclic dependencies
     "Tests/misc/plistlib_test.py"
+    "Tests/varLib/interpolatable_test.py"
     "Tests/pens"
     "Tests/ufoLib"
   ];
