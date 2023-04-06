From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.nvchecker: 2.10 -> 2.11
Date: Thu, 06 Apr 2023 17:50:45 +0000
Message-ID: <225027.patch.94a43ef87836@nixpkgs.nixlore.dev>
In-Reply-To: <225027@nixpkgs.nixlore.dev>
References: <225027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225027/commits/94a43ef878363525c920c39088d7a09808970be1
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/lilydjwg/nvchecker/releases/tag/v2.11
---
 pkgs/development/python-modules/nvchecker/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/nvchecker/default.nix b/pkgs/development/python-modules/nvchecker/default.nix
index c6ab97d9c8fa..0053b81d9a07 100644
--- a/pkgs/development/python-modules/nvchecker/default.nix
+++ b/pkgs/development/python-modules/nvchecker/default.nix
@@ -1,6 +1,6 @@
 { lib
 , aiohttp
-, appdirs
+, platformdirs
 , buildPythonPackage
 , docutils
 , fetchFromGitHub
@@ -20,8 +20,8 @@
 
 buildPythonPackage rec {
   pname = "nvchecker";
-  version = "2.10";
-  format = "setuptools";
+  version = "2.11";
+  format = "pyproject";
 
   disabled = pythonOlder "3.7";
 
@@ -29,7 +29,7 @@ buildPythonPackage rec {
     owner = "lilydjwg";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-NxHeHT56JCu8Gn/B4IcvPtgGcWH8V9CUQkJeKFcGk/Q=";
+    hash = "sha256-b/EGn26gTpnYuy2h6shnJI1dRwhl41eKJHzDJoFG1YI=";
   };
 
   nativeBuildInputs = [
@@ -39,7 +39,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     aiohttp
-    appdirs
+    platformdirs
     packaging
     pycurl
     setuptools
