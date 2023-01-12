From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.bite-parser: 0.1.3 -> 0.2.1
Date: Thu, 12 Jan 2023 10:02:48 +0000
Message-ID: <210337.patch.6c8ccd6bb6af@nixpkgs.nixlore.dev>
In-Reply-To: <210337@nixpkgs.nixlore.dev>
References: <210337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210337/commits/6c8ccd6bb6afc7e961cf59776b0842cf79a4b0e7
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/jgosmann/bite-parser/blob/v0.2.1/CHANGELOG.rst
---
 pkgs/development/python-modules/bite-parser/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/bite-parser/default.nix b/pkgs/development/python-modules/bite-parser/default.nix
index dc11813554af..66cafb2434db 100644
--- a/pkgs/development/python-modules/bite-parser/default.nix
+++ b/pkgs/development/python-modules/bite-parser/default.nix
@@ -10,15 +10,16 @@
 
 buildPythonPackage rec {
   pname = "bite-parser";
-  version = "0.1.3";
+  version = "0.2.1";
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.8";
 
   format = "pyproject";
 
   src = fetchPypi {
-    inherit pname version;
-    sha256 = "0f246e98a5556d6ed9a33fda1e94c3ab906305729feb30d25e35344b3e1c1fd9";
+    pname = "bite_parser";
+    inherit version;
+    hash = "sha256-PmZCCQzxCfCq6Mr1qn03tj/7/0we9Bfk5fj4K+wMhsk=";
   };
 
   nativeBuildInputs = [
