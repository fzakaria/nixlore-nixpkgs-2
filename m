From: "David Lahm" <david@klinger-lahm.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/15] minetestWithMods: removed discarded set fields from function call.
Date: Thu, 06 Oct 2022 12:36:32 +0000
Message-ID: <194749.patch.5394bf3c5ef7@nixpkgs.nixlore.dev>
In-Reply-To: <194749@nixpkgs.nixlore.dev>
References: <194749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194749/commits/5394bf3c5ef7a51fb73156c0e4fc0aa77e5a27ad
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2b09b898f7b7..973bf09fc86b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -34032,8 +34032,6 @@ with pkgs;
   minetestWithMods = import ../games/minetest/minetest-with-mods.nix
                                 pkgs
                                 {
-                                    inherit symlinkJoin;
-                                    inherit makeWrapper;
                                     inherit minetest-mods;
                                     inherit minetest;
                                   };
