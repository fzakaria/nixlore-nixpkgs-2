From: "toastal" <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] soupault: 3.1.0 -> 3.2.0
Date: Sun, 24 Oct 2021 05:44:02 +0000
Message-ID: <142711.patch.d08875a433b4@nixpkgs.nixlore.dev>
In-Reply-To: <142711@nixpkgs.nixlore.dev>
References: <142711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142711/commits/d08875a433b47f8d1360568054f7c751ce88c9b7
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/dmbaturin/soupault/releases/tag/3.2.0

Currently this appears to be blocked by lambdasoup upgrading to 0.7.3
though
---
 pkgs/tools/typesetting/soupault/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/typesetting/soupault/default.nix b/pkgs/tools/typesetting/soupault/default.nix
index 5b0619468efb..a511456e02eb 100644
--- a/pkgs/tools/typesetting/soupault/default.nix
+++ b/pkgs/tools/typesetting/soupault/default.nix
@@ -2,7 +2,7 @@
 
 ocamlPackages.buildDunePackage rec {
   pname = "soupault";
-  version = "3.1.0";
+  version = "3.2.0";
 
   useDune2 = true;
 
@@ -10,7 +10,7 @@ ocamlPackages.buildDunePackage rec {
     owner = "dmbaturin";
     repo = pname;
     rev = version;
-    sha256 = "sha256-SVNC2DbdciunSKTCmmX0SqaEXMe1DkVX4VJTqriI8Y4=";
+    sha256 = "sha256-T1K/ntCK19LfPmMtaAa9c1JjSL+5dax2SNhM4yUFln4=";
   };
 
   buildInputs = with ocamlPackages; [
@@ -23,6 +23,7 @@ ocamlPackages.buildDunePackage rec {
     lambdasoup
     lua-ml
     logs
+    markup
     odate
     otoml
     re
