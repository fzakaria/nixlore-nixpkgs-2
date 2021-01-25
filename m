From: "Jonathan Strickland" <djanatyn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] hhexen: fix arguments
Date: Mon, 25 Jan 2021 16:52:24 +0000
Message-ID: <110792.patch.ff0595a9c527@nixpkgs.nixlore.dev>
In-Reply-To: <110792@nixpkgs.nixlore.dev>
References: <110792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110792/commits/ff0595a9c5279c4a4feaf888a77073296b0e5f27
X-GitHub-Login: djanatyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/games/hhexen/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/hhexen/default.nix b/pkgs/games/hhexen/default.nix
index 6f5ebc75ff18..0306c54ef4ee 100644
--- a/pkgs/games/hhexen/default.nix
+++ b/pkgs/games/hhexen/default.nix
@@ -1,4 +1,4 @@
-{ fetchurl, SDL, stdenv }:
+{ lib, fetchurl, SDL, stdenv }:
 
 stdenv.mkDerivation rec {
   name = "hhexen";
