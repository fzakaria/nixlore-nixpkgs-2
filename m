From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.dipy: 1.5.0 -> 1.7.0
Date: Mon, 01 May 2023 12:41:22 +0000
Message-ID: <229277.patch.4faf10e97859@nixpkgs.nixlore.dev>
In-Reply-To: <229277@nixpkgs.nixlore.dev>
References: <229277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229277/commits/4faf10e97859351984739953fbf52ff498ff384f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dipy/dipy/compare/refs/tags/1.5.0...1.7.0
---
 pkgs/development/python-modules/dipy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dipy/default.nix b/pkgs/development/python-modules/dipy/default.nix
index 8a69a5f7de50..f8b3b169d5b4 100644
--- a/pkgs/development/python-modules/dipy/default.nix
+++ b/pkgs/development/python-modules/dipy/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "dipy";
-  version = "1.5.0";
+  version = "1.7.0";
 
   disabled = pythonOlder "3.6";
 
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     owner = "dipy";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-kJ8JbnNpjTqGJXwwMTqZdgeN8fOEuxarycunDCRLB74=";
+    hash = "sha256-sfqCK2r9Io1gDDHL9s9R37J0h9KcOQML3B2zJx2+QuA=";
   };
 
   nativeBuildInputs = [ cython packaging ];
