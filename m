From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fig2dev: cosmetic rewriting
Date: Wed, 03 Feb 2021 04:08:10 +0000
Message-ID: <111697.patch.4661238e7991@nixpkgs.nixlore.dev>
In-Reply-To: <111697@nixpkgs.nixlore.dev>
References: <111697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111697/commits/4661238e7991fe3e44ddf2b84ec095ec458dabeb
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/fig2dev/default.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/graphics/fig2dev/default.nix b/pkgs/applications/graphics/fig2dev/default.nix
index 667f5afe5793..99e8478224f4 100644
--- a/pkgs/applications/graphics/fig2dev/default.nix
+++ b/pkgs/applications/graphics/fig2dev/default.nix
@@ -1,5 +1,15 @@
-{ lib, stdenv, fetchurl, ghostscript, libpng, makeWrapper
-, coreutils, bc, gnugrep, gawk, gnused } :
+{ lib
+, stdenv
+, fetchurl
+, ghostscript
+, libpng
+, makeWrapper
+, coreutils
+, bc
+, gnugrep
+, gawk
+, gnused
+}:
 
 stdenv.mkDerivation rec {
   pname = "fig2dev";
