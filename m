From: "David Lahm" <david@klinger-lahm.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] minetestWithMods: trailing whitespace removed.
Date: Sun, 04 Sep 2022 12:51:17 +0000
Message-ID: <189724.patch.17b742d1aff6@nixpkgs.nixlore.dev>
In-Reply-To: <189724@nixpkgs.nixlore.dev>
References: <189724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189724/commits/17b742d1aff603e49082adbadcb881a0dbc5598d
X-GitHub-Login: hllizi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 39ae2e16c776..406ffcd95bde 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -31878,7 +31878,7 @@ with pkgs;
 
   minetest-mods = callPackage ../games/minetest/mods { };
 
-  minetestWithMods = import ../games/minetest/minetest-with-mods.nix 
+  minetestWithMods = import ../games/minetest/minetest-with-mods.nix
                                 pkgs
                                 {
                                     inherit symlinkJoin;
