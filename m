From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.ciscoconfparse: 1.7.18 -> 1.7.24
Date: Mon, 15 May 2023 08:32:48 +0000
Message-ID: <232006.patch.c984f4414cb3@nixpkgs.nixlore.dev>
In-Reply-To: <232006@nixpkgs.nixlore.dev>
References: <232006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232006/commits/c984f4414cb3673b2b04834e89fdc4df4865607a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mpenning/ciscoconfparse/compare/refs/tags/1.7.18...1.7.24

Changelog: https://github.com/mpenning/ciscoconfparse/blob/1.7.24/CHANGES.md
---
 pkgs/development/python-modules/ciscoconfparse/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ciscoconfparse/default.nix b/pkgs/development/python-modules/ciscoconfparse/default.nix
index 803cfb7b6fa0..83035774d05a 100644
--- a/pkgs/development/python-modules/ciscoconfparse/default.nix
+++ b/pkgs/development/python-modules/ciscoconfparse/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "ciscoconfparse";
-  version = "1.7.18";
+  version = "1.7.24";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     owner = "mpenning";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-jWInSqvMuwYJTPqHnrYWhMH/HvaQc2dFRqQu4RGFr28=";
+    hash = "sha256-vL/CQdYcOP356EyRToviWylP1EBtxmeov6qkhfQNZ2Y=";
   };
 
   postPatch = ''
