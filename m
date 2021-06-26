From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-izone: 1.1.5 -> 1.1.6
Date: Sat, 26 Jun 2021 22:58:31 +0000
Message-ID: <128260.patch.81285f4cf36c@nixpkgs.nixlore.dev>
In-Reply-To: <128260@nixpkgs.nixlore.dev>
References: <128260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128260/commits/81285f4cf36c644ea4e0e648285ea23aeb3a7d6e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Swamp-Ig/pizone/releases/tag/v1.1.6
---
 .../python-modules/python-izone/default.nix           | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/python-izone/default.nix b/pkgs/development/python-modules/python-izone/default.nix
index 5033ef3e2cff..4bd1f988d455 100644
--- a/pkgs/development/python-modules/python-izone/default.nix
+++ b/pkgs/development/python-modules/python-izone/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "python-izone";
-  version = "1.1.5";
+  version = "1.1.6";
 
   disabled = pythonOlder "3.5";
 
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "Swamp-Ig";
     repo = "pizone";
     rev = "v${version}";
-    sha256 = "0ilvawlhyg5p08ri26zbcvgysrfsmza23scy4ijrx3jbc3669r2c";
+    sha256 = "sha256-zgE1ccEPSa9nX0SEMN02VEGfnHexk/+jCJe7ugUL5UA=";
   };
 
   propagatedBuildInputs = [
@@ -33,13 +33,6 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  disabledTests = [
-    # attempt network connection
-    "test_fail_on_connect"
-    "test_connection_lost"
-    "test_ip_addr_change"
-  ];
-
   pythonImportsCheck = [ "pizone" ];
 
   meta = with lib; {
