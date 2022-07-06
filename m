From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/25] python3Packages.pydeconz: 92 -> 96
Date: Wed, 06 Jul 2022 21:11:49 +0000
Message-ID: <180400.patch.2406e2ea3d98@nixpkgs.nixlore.dev>
In-Reply-To: <180400@nixpkgs.nixlore.dev>
References: <180400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180400/commits/2406e2ea3d98fa4956f4c73f882f635aa5e4567b
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pydeconz/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pydeconz/default.nix b/pkgs/development/python-modules/pydeconz/default.nix
index 965b4ecf6202..a8e661e58d72 100644
--- a/pkgs/development/python-modules/pydeconz/default.nix
+++ b/pkgs/development/python-modules/pydeconz/default.nix
@@ -4,6 +4,7 @@
 , async-timeout
 , buildPythonPackage
 , fetchFromGitHub
+, orjson
 , pytest-aiohttp
 , pytestCheckHook
 , pythonOlder
@@ -11,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "pydeconz";
-  version = "92";
+  version = "96";
   format = "setuptools";
 
   disabled = pythonOlder "3.9";
@@ -20,12 +21,13 @@ buildPythonPackage rec {
     owner = "Kane610";
     repo = "deconz";
     rev = "refs/tags/v${version}";
-    hash = "sha256-qA7AgiiRBq1ekBcQDC8LlLnZLthA0QFZpxNUZdrMMIA=";
+    hash = "sha256-6W8GPsIvFlbgXkkN5tJEXyGKsjLfdJzgP8VS07lYZn4=";
   };
 
   propagatedBuildInputs = [
     aiohttp
     async-timeout
+    orjson
   ];
 
   checkInputs = [
