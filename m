From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python311Packages.syrupy: 4.3.0 -> 4.4.0
Date: Fri, 01 Sep 2023 15:05:42 +0000
Message-ID: <252795.patch.a053f29eff46@nixpkgs.nixlore.dev>
In-Reply-To: <252795@nixpkgs.nixlore.dev>
References: <252795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252795/commits/a053f29eff467d47e5ad2a81c0e86490ff3964c1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tophat/syrupy/compare/refs/tags/v4.3.0...v4.4.0

Changelog: https://github.com/tophat/syrupy/releases/tag/v4.4.0
---
 pkgs/development/python-modules/syrupy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/syrupy/default.nix b/pkgs/development/python-modules/syrupy/default.nix
index f5da2da0be784..b1e912a605fa3 100644
--- a/pkgs/development/python-modules/syrupy/default.nix
+++ b/pkgs/development/python-modules/syrupy/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "syrupy";
-  version = "4.3.0";
+  version = "4.4.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.8.1";
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "tophat";
     repo = "syrupy";
     rev = "refs/tags/v${version}";
-    hash = "sha256-LYODe+92ubaj1tDAq1bH/fKE+XnrTiLx98OYgP4M24Q=";
+    hash = "sha256-KTUd8gZJtZ8mGKKoptt90qMRd0NMzpTUfrcrP2nVYM0=";
   };
 
   nativeBuildInputs = [
