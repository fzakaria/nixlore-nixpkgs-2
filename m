From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python311Packages.hdfs: 2.5.8 -> 2.6.0
Date: Tue, 30 May 2023 22:15:55 +0000
Message-ID: <235074.patch.68aa95263966@nixpkgs.nixlore.dev>
In-Reply-To: <235074@nixpkgs.nixlore.dev>
References: <235074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235074/commits/68aa95263966b87033867334185e010915554033
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mtth/hdfs/compare/refs/tags/2.5.8...2.6.0

Changelog: https://github.com/mtth/hdfs/releases/tag/2.6.0
---
 pkgs/development/python-modules/hdfs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hdfs/default.nix b/pkgs/development/python-modules/hdfs/default.nix
index dd36cf674791..19a6627ff9b0 100644
--- a/pkgs/development/python-modules/hdfs/default.nix
+++ b/pkgs/development/python-modules/hdfs/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "hdfs";
-  version = "2.5.8";
+  version = "2.6.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -23,7 +23,7 @@ buildPythonPackage rec {
     owner = "mtth";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-94Q3IUoX1Cb+uRqvsfpVZJ1koJSx5cQ3/XpYJ0gkQNU=";
+    hash = "sha256-r3zt0upD+wzHZh8ktFpztcz3agM5sjz+nb/19ErD3ko=";
   };
 
   propagatedBuildInputs = [
