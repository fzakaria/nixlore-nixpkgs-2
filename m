From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] python310Packages.yalexs: 1.3.3 -> 1.5.1
Date: Wed, 24 May 2023 11:15:54 +0000
Message-ID: <233800.patch.4652001fbf61@nixpkgs.nixlore.dev>
In-Reply-To: <233800@nixpkgs.nixlore.dev>
References: <233800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233800/commits/4652001fbf61e958693ba095dfc53d2043b6f82f
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bdraco/yalexs/compare/refs/tags/v1.3.3...v1.5.1

Changelog: https://github.com/bdraco/yalexs/releases/tag/v1.5.1
(cherry picked from commit bd163c9308b2ece009f3f250addadaef81f7f1ba)
---
 pkgs/development/python-modules/yalexs/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/yalexs/default.nix b/pkgs/development/python-modules/yalexs/default.nix
index cd41d312d62b..29e9dbdfd37a 100644
--- a/pkgs/development/python-modules/yalexs/default.nix
+++ b/pkgs/development/python-modules/yalexs/default.nix
@@ -4,6 +4,7 @@
 , aioresponses
 , aiounittest
 , buildPythonPackage
+, ciso8601
 , fetchFromGitHub
 , pubnub
 , pyjwt
@@ -16,7 +17,7 @@
 
 buildPythonPackage rec {
   pname = "yalexs";
-  version = "1.3.3";
+  version = "1.5.1";
   format = "setuptools";
 
   disabled = pythonOlder "3.9";
@@ -25,12 +26,13 @@ buildPythonPackage rec {
     owner = "bdraco";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-dUiaz1adXsiVji1YZYkYN6NCFGzAWIBPjVTeyvUaiqU=";
+    hash = "sha256-8aOLDjWZOqAsnldxUtUBcuT7pBbZHPnPSmQCF/oqNYw=";
   };
 
   propagatedBuildInputs = [
     aiofiles
     aiohttp
+    ciso8601
     pubnub
     pyjwt
     python-dateutil
