From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python311Packages.zeroconf: 0.114.0 -> 0.115.0
Date: Wed, 27 Sep 2023 10:34:20 +0000
Message-ID: <257630.patch.de0e90b2e3d3@nixpkgs.nixlore.dev>
In-Reply-To: <257630@nixpkgs.nixlore.dev>
References: <257630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257630/commits/de0e90b2e3d395e2a940a105c0ae850493c128b1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jstasiak/python-zeroconf/compare/refs/tags/0.114.0...0.115.0

Changelog: https://github.com/python-zeroconf/python-zeroconf/releases/tag/0.115.0
---
 pkgs/development/python-modules/zeroconf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/zeroconf/default.nix b/pkgs/development/python-modules/zeroconf/default.nix
index 93598d0c5c83..5e3610c2c053 100644
--- a/pkgs/development/python-modules/zeroconf/default.nix
+++ b/pkgs/development/python-modules/zeroconf/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "zeroconf";
-  version = "0.114.0";
+  version = "0.115.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -24,7 +24,7 @@ buildPythonPackage rec {
     owner = "jstasiak";
     repo = "python-zeroconf";
     rev = "refs/tags/${version}";
-    hash = "sha256-yEmbPhygOtnmoyoClSgcFFQrpiyncv/9o/F8MacA6PM=";
+    hash = "sha256-KZ9KnXOXQIbW+gEWeDyhShUvPkHu9UXvUkZ7UsTXLOg=";
   };
 
   nativeBuildInputs = [
