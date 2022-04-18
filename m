From: "Vincent Laporte" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Mon, 18 Apr 2022 19:22:03 +0000
Message-ID: <169226.patch.f8663bd90897@nixpkgs.nixlore.dev>
In-Reply-To: <169226@nixpkgs.nixlore.dev>
References: <169226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169226/commits/f8663bd9089709da417d2f661118d849f1f35a5e
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/gd4o/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/gd4o/default.nix b/pkgs/development/ocaml-modules/gd4o/default.nix
index 7ed5e45e8657..19a1b42f06bd 100644
--- a/pkgs/development/ocaml-modules/gd4o/default.nix
+++ b/pkgs/development/ocaml-modules/gd4o/default.nix
@@ -1,7 +1,7 @@
 { lib, stdenv, fetchurl, ocaml, gd, freetype, findlib, zlib, libpng, libjpeg }:
 
 stdenv.mkDerivation rec {
-  pname = "gd4o";
+  pname = "ocaml${ocaml.version}-gd4o";
   version = "1.0a5";
 
   src = fetchurl {
