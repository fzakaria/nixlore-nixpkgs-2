From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.pytap2: 2.2.0 -> 2.3.0
Date: Sat, 29 Apr 2023 22:58:48 +0000
Message-ID: <229004.patch.ab611653454e@nixpkgs.nixlore.dev>
In-Reply-To: <229004@nixpkgs.nixlore.dev>
References: <229004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229004/commits/ab611653454ee8d8097896e45f5d970161e8bf0a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/johnthagen/pytap2/compare/v2.2.0...v2.3.0
---
 pkgs/development/python-modules/pytap2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytap2/default.nix b/pkgs/development/python-modules/pytap2/default.nix
index 7f5f656fdd4e..d78a7b364779 100644
--- a/pkgs/development/python-modules/pytap2/default.nix
+++ b/pkgs/development/python-modules/pytap2/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage rec {
   pname = "pytap2";
-  version = "2.2.0";
+  version = "2.3.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -17,7 +17,7 @@ buildPythonPackage rec {
     owner = "johnthagen";
     repo = "pytap2";
     rev = "v${version}";
-    hash = "sha256-/t0Seg+8ZrOWOHBu9ftE1xkrnDeoYdHopXBvJTMGYRI=";
+    hash = "sha256-GN8yFnS7HVgIP73/nVtYnwwhCBI9doGHLGSOaFiWIdw=";
   };
 
   propagatedBuildInputs = [
