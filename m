From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/tools/graphics/ditaa/default.nix
Date: Tue, 20 Jul 2021 10:57:50 +0000
Message-ID: <130758.patch.455b3e799781@nixpkgs.nixlore.dev>
In-Reply-To: <130758@nixpkgs.nixlore.dev>
References: <130758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130758/commits/455b3e7997813b294a632d0102b4ef6a647445b0
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Leo <github@ca.em0lar.de>
---
 pkgs/tools/graphics/ditaa/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/graphics/ditaa/default.nix b/pkgs/tools/graphics/ditaa/default.nix
index 014ecf9c5ddc..5cffcf0a3d62 100644
--- a/pkgs/tools/graphics/ditaa/default.nix
+++ b/pkgs/tools/graphics/ditaa/default.nix
@@ -1,6 +1,6 @@
 { lib, stdenv, fetchurl, jre }:
 
-stdenv.mkDerivation rec rec {
+stdenv.mkDerivation rec {
   pname = "ditaa";
   version = "0.11.0";
 
