From: "David Lahm" <david@klinger-lahm.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/15] minetestWithMods: trailing whitespace removed.
Date: Thu, 06 Oct 2022 12:36:31 +0000
Message-ID: <194749.patch.6f74f48c625e@nixpkgs.nixlore.dev>
In-Reply-To: <194749@nixpkgs.nixlore.dev>
References: <194749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194749/commits/6f74f48c625e5e1be4a71d18277871844ab1cc9e
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 495b8f0b4482..2b09b898f7b7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -34029,7 +34029,7 @@ with pkgs;
 
   minetest-mods = callPackage ../games/minetest/mods { };
 
-  minetestWithMods = import ../games/minetest/minetest-with-mods.nix 
+  minetestWithMods = import ../games/minetest/minetest-with-mods.nix
                                 pkgs
                                 {
                                     inherit symlinkJoin;
