From: "Travis Whitton" <tinymountain@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/games/maelstrom/default.nix
Date: Tue, 23 Feb 2021 22:32:31 +0000
Message-ID: <114179.patch.a1a446c628c5@nixpkgs.nixlore.dev>
In-Reply-To: <114179@nixpkgs.nixlore.dev>
References: <114179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114179/commits/a1a446c628c56f31fe3868c1607a0b8b92b61ccd
X-GitHub-Login: tmountain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Lassulus <github@lassul.us>
---
 pkgs/games/maelstrom/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/maelstrom/default.nix b/pkgs/games/maelstrom/default.nix
index 8f0aeade089f..5f78e34edac9 100644
--- a/pkgs/games/maelstrom/default.nix
+++ b/pkgs/games/maelstrom/default.nix
@@ -1,7 +1,7 @@
 { lib, stdenv, fetchurl, makeDesktopItem, SDL2, SDL2_net }:
 
 stdenv.mkDerivation rec {
-  name = "maelstrom";
+  pname = "maelstrom";
   version = "3.0.7";
 
   src = fetchurl {
