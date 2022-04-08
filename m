From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pylama: 8.3.7 -> 8.3.8
Date: Fri, 08 Apr 2022 01:32:19 +0000
Message-ID: <167801.patch.745790d3c128@nixpkgs.nixlore.dev>
In-Reply-To: <167801@nixpkgs.nixlore.dev>
References: <167801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167801/commits/745790d3c1285ab3eb486cb3c66e16c2ebf37c70
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/klen/pylama/blob/8.3.8/Changelog
---
 pkgs/development/python-modules/pylama/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pylama/default.nix b/pkgs/development/python-modules/pylama/default.nix
index 5d8674aac023..0289b2462136 100644
--- a/pkgs/development/python-modules/pylama/default.nix
+++ b/pkgs/development/python-modules/pylama/default.nix
@@ -17,7 +17,7 @@
 
 buildPythonPackage rec {
   pname = "pylama";
-  version = "8.3.7";
+  version = "8.3.8";
 
   format = "setuptools";
 
@@ -26,7 +26,7 @@ buildPythonPackage rec {
     owner = "klen";
     repo = "pylama";
     rev = version;
-    hash = "sha256-//mrvZb4bT4aATURqa4g1DUagYe9SoP3o3OrwmiEJnI=";
+    hash = "sha256-g6Lq5NaieUI/alxqoVFfL5VaCHwB/jLcp02/N1W69yE=";
   };
 
   patches = [
@@ -72,6 +72,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Code audit tool for python";
     homepage = "https://github.com/klen/pylama";
+    changelog = "https://github.com/klen/pylama/blob/${version}/Changelog";
     license = licenses.mit;
     maintainers = with maintainers; [ dotlambda ];
   };
