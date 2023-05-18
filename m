From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.yalexs: 1.3.3 -> 1.4.6
Date: Thu, 18 May 2023 14:05:12 +0000
Message-ID: <232626.patch.6c1c57f78608@nixpkgs.nixlore.dev>
In-Reply-To: <232626@nixpkgs.nixlore.dev>
References: <232626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232626/commits/6c1c57f7860838239765d3edc15802441c11b160
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bdraco/yalexs/compare/refs/tags/v1.3.3...v1.4.6

Changelog: https://github.com/bdraco/yalexs/releases/tag/v1.4.6
---
 pkgs/development/python-modules/yalexs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/yalexs/default.nix b/pkgs/development/python-modules/yalexs/default.nix
index cd41d312d62b..eb376fe893a7 100644
--- a/pkgs/development/python-modules/yalexs/default.nix
+++ b/pkgs/development/python-modules/yalexs/default.nix
@@ -16,7 +16,7 @@
 
 buildPythonPackage rec {
   pname = "yalexs";
-  version = "1.3.3";
+  version = "1.4.6";
   format = "setuptools";
 
   disabled = pythonOlder "3.9";
@@ -25,7 +25,7 @@ buildPythonPackage rec {
     owner = "bdraco";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-dUiaz1adXsiVji1YZYkYN6NCFGzAWIBPjVTeyvUaiqU=";
+    hash = "sha256-c5/CGny3s6ta/nVSx6a5i0Sd3MVBnbiGaAqQ/j4iHi8=";
   };
 
   propagatedBuildInputs = [
