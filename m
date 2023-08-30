From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python311Packages.zeroconf: 0.85.0 -> 0.86.0
Date: Wed, 30 Aug 2023 13:21:50 +0000
Message-ID: <252345.patch.2ae65624f0ce@nixpkgs.nixlore.dev>
In-Reply-To: <252345@nixpkgs.nixlore.dev>
References: <252345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252345/commits/2ae65624f0ceac2d413cffc893274d20a2e23e9d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jstasiak/python-zeroconf/compare/refs/tags/0.85.0...0.86.0

Changelog: https://github.com/python-zeroconf/python-zeroconf/releases/tag/0.86.0
---
 pkgs/development/python-modules/zeroconf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/zeroconf/default.nix b/pkgs/development/python-modules/zeroconf/default.nix
index 7b441bea1ef45..66a10d59b2097 100644
--- a/pkgs/development/python-modules/zeroconf/default.nix
+++ b/pkgs/development/python-modules/zeroconf/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "zeroconf";
-  version = "0.85.0";
+  version = "0.86.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -24,7 +24,7 @@ buildPythonPackage rec {
     owner = "jstasiak";
     repo = "python-zeroconf";
     rev = "refs/tags/${version}";
-    hash = "sha256-2DqjB25i8aeZoEZHLybu7e6tC3bK6GvWT0BoD2XR3Bg=";
+    hash = "sha256-fzrQbJEJKSGi++UIBp8vuFDmvDwfCBKjk44lxwzfpqs=";
   };
 
   nativeBuildInputs = [
