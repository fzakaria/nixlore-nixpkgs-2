From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.jsonpatch: 1.32 -> 1.33
Date: Fri, 18 Aug 2023 10:24:25 +0000
Message-ID: <249929.patch.e9bb101a89b2@nixpkgs.nixlore.dev>
In-Reply-To: <249929@nixpkgs.nixlore.dev>
References: <249929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249929/commits/e9bb101a89b2e47852c5faea5a62392c00ecb989
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/stefankoegl/python-json-patch/compare/v1.32...v1.33
---
 pkgs/development/python-modules/jsonpatch/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jsonpatch/default.nix b/pkgs/development/python-modules/jsonpatch/default.nix
index 0f117cb0d5e1..6be16c7cde64 100644
--- a/pkgs/development/python-modules/jsonpatch/default.nix
+++ b/pkgs/development/python-modules/jsonpatch/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage rec {
   pname = "jsonpatch";
-  version = "1.32";
+  version = "1.33";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -17,7 +17,7 @@ buildPythonPackage rec {
     owner = "stefankoegl";
     repo = "python-json-patch";
     rev = "v${version}";
-    hash = "sha256-JMGBgYjnjHQ5JpzDwJcR2nVZfzmQ8ZZtcB0GsJ9Q4Jc=";
+    hash = "sha256-JHBB64LExzHQVoFF2xcsqGlNWX/YeEBa1M/TmfeQLWI=";
   };
 
   propagatedBuildInputs = [
