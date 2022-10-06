From: "David Lahm" <david@klinger-lahm.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/15] minetestWithMods: trailing whitespace removed.
Date: Thu, 06 Oct 2022 12:36:30 +0000
Message-ID: <194749.patch.7629d3d272ce@nixpkgs.nixlore.dev>
In-Reply-To: <194749@nixpkgs.nixlore.dev>
References: <194749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194749/commits/7629d3d272cefa14a9949d53302adfdb45506aad
X-GitHub-Login: fgaz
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
