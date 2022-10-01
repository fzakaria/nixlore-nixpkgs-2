From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.otoml: 1.0.1 -> 1.0.2
Date: Sat, 01 Oct 2022 13:02:37 +0000
Message-ID: <193905.patch.074008ad2179@nixpkgs.nixlore.dev>
In-Reply-To: <193905@nixpkgs.nixlore.dev>
References: <193905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193905/commits/074008ad2179b2a0132c66d18d7a4ee650eb708e
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/dmbaturin/otoml/releases/tag/1.0.2
---
 pkgs/development/ocaml-modules/otoml/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/ocaml-modules/otoml/default.nix b/pkgs/development/ocaml-modules/otoml/default.nix
index d69df70f772f..3f06a098d0e1 100644
--- a/pkgs/development/ocaml-modules/otoml/default.nix
+++ b/pkgs/development/ocaml-modules/otoml/default.nix
@@ -8,9 +8,7 @@
 
 buildDunePackage rec {
   pname = "otoml";
-  version = "1.0.1";
-
-  useDune2 = true;
+  version = "1.0.2";
 
   minimalOCamlVersion = "4.08";
 
@@ -18,7 +16,7 @@ buildDunePackage rec {
     owner = "dmbaturin";
     repo = pname;
     rev = version;
-    sha256 = "sha256-2WGuq4ZLbLvfG6WZ3iimiSMqMYHCuruZc1EttZ/5rBE=";
+    sha256 = "sha256-Xd3fHBN1f+tvgRFCxD/Gz8/lIvezknz7Zy3EtdqoTEM=";
   };
 
   strictDeps = true;
@@ -29,6 +27,7 @@ buildDunePackage rec {
 
   meta = {
     description = "A TOML parsing and manipulation library for OCaml";
+    changelog = "https://github.com/dmbaturin/otoml/raw/${version}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.vbgl ];
     inherit (src.meta) homepage;
