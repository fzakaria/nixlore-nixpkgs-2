From: "Rudi Grinberg" <me@rgrinberg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] odoc-parser: 0.9.0 -> 1.0.0
Date: Sun, 26 Dec 2021 08:03:54 +0000
Message-ID: <152199.patch.70d44a70864e@nixpkgs.nixlore.dev>
In-Reply-To: <152199@nixpkgs.nixlore.dev>
References: <152199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152199/commits/70d44a70864ec2f0bac8c21a2270f04ff8c22ac6
X-GitHub-Login: rgrinberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/odoc-parser/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/odoc-parser/default.nix b/pkgs/development/ocaml-modules/odoc-parser/default.nix
index 4e222ded394f..e2c2e4a44a37 100644
--- a/pkgs/development/ocaml-modules/odoc-parser/default.nix
+++ b/pkgs/development/ocaml-modules/odoc-parser/default.nix
@@ -2,13 +2,13 @@
 
 buildDunePackage rec {
   pname = "odoc-parser";
-  version = "0.9.0";
+  version = "1.0.0";
 
   minimumOCamlVersion = "4.02";
 
   src = fetchurl {
     url = "https://github.com/ocaml-doc/odoc-parser/releases/download/${version}/odoc-parser-${version}.tbz";
-    sha256 = "0ydxy2sj2w9i4vvyjnxplgmp5gbkp5ilnv36pvk4vgrrmldss3fz";
+    sha256 = "sha256-tqoI6nGp662bK+vE2h7aDXE882dObVfRBFnZNChueqE=";
   };
 
   useDune2 = true;
