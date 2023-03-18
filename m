From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.bleak: 0.19.5 -> 0.20.0
Date: Sat, 18 Mar 2023 17:48:31 +0000
Message-ID: <221880.patch.a039d1a27400@nixpkgs.nixlore.dev>
In-Reply-To: <221880@nixpkgs.nixlore.dev>
References: <221880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221880/commits/a039d1a27400104f0f776eae3a2d1bd33d678273
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/hbldh/bleak/compare/refs/tags/v0.19.5...v0.20.0

Changelog: https://github.com/hbldh/bleak/blob/v0.20.0/CHANGELOG.rst
---
 pkgs/development/python-modules/bleak/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bleak/default.nix b/pkgs/development/python-modules/bleak/default.nix
index 3dc133fefcc7..da6b66822a2f 100644
--- a/pkgs/development/python-modules/bleak/default.nix
+++ b/pkgs/development/python-modules/bleak/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "bleak";
-  version = "0.19.5";
+  version = "0.20.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.8";
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     owner = "hbldh";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-KKZrp5yNuslEPn/TS4eAOMT48C4A5Da5/NhklyFcy7M=";
+    hash = "sha256-jR9s2d31bnDesrPXH+ZvIEFcZHL3UWf1DiB85GQBcaQ=";
   };
 
   nativeBuildInputs = [
