From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] python310Packages.flake8: 5.0.4 -> 6.0.0
Date: Mon, 28 Nov 2022 00:31:53 +0000
Message-ID: <203378.patch.9b35a4140893@nixpkgs.nixlore.dev>
In-Reply-To: <203378@nixpkgs.nixlore.dev>
References: <203378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203378/commits/9b35a4140893585cce07e0dcc1c6e7f2cc242de2
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/PyCQA/flake8/blob/main/docs/source/release-notes/6.0.0.rst
---
 pkgs/development/python-modules/flake8/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/flake8/default.nix b/pkgs/development/python-modules/flake8/default.nix
index d2827d7f2194..1ce4b7f310e9 100644
--- a/pkgs/development/python-modules/flake8/default.nix
+++ b/pkgs/development/python-modules/flake8/default.nix
@@ -12,9 +12,9 @@
 
 buildPythonPackage rec {
   pname = "flake8";
-  version = "5.0.4";
+  version = "6.0.0";
 
-  disabled = pythonOlder "3.6";
+  disabled = pythonOlder "3.8";
 
   format = "setuptools";
 
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     owner = "PyCQA";
     repo = "flake8";
     rev = version;
-    hash = "sha256-Os8HIoM07/iOBMm+0WxdQj32pJJOJ8mkh+yLHpqkLXg=";
+    hash = "sha256-dN9LlLpQ/ZoVIFrAQ1NxMvsHqWsgdJVLUIAFwkheEL4=";
   };
 
   propagatedBuildInputs = [
