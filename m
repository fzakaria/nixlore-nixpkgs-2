From: "David Lahm" <david@klinger-lahm.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] minetestWithMods: trailing whitespace removed.
Date: Sun, 04 Sep 2022 12:51:16 +0000
Message-ID: <189724.patch.056c80888ecc@nixpkgs.nixlore.dev>
In-Reply-To: <189724@nixpkgs.nixlore.dev>
References: <189724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189724/commits/056c80888ecc62035229faad3199c256656d9bea
X-GitHub-Login: hllizi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/minetest/mods/build-minetest-mod.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/minetest/mods/build-minetest-mod.nix b/pkgs/games/minetest/mods/build-minetest-mod.nix
index 691b93e6bde1..657051482fbc 100644
--- a/pkgs/games/minetest/mods/build-minetest-mod.nix
+++ b/pkgs/games/minetest/mods/build-minetest-mod.nix
@@ -3,7 +3,7 @@
 rec {
   buildMinetestMod =
     attrs@{
-      name ? "${attrs.pname}", 
+      name ? "${attrs.pname}",
       namePrefix ? "",
       src,
       unpackPhase ? "",
