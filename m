From: "Facteur Pat" <kevin.unger@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] cockatrice: 2.8.0 -> 2.8.1-beta
Date: Fri, 12 Mar 2021 20:54:06 +0000
Message-ID: <116100.patch.051db0e3a0a1@nixpkgs.nixlore.dev>
In-Reply-To: <116100@nixpkgs.nixlore.dev>
References: <116100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116100/commits/051db0e3a0a1bfd2c32e9d7e03ac2829cb8b836b
X-GitHub-Login: kevung
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

change gpl2 into gpl2Plus
---
 pkgs/games/cockatrice/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/cockatrice/default.nix b/pkgs/games/cockatrice/default.nix
index 8f9288f807cc..1388d830a9e7 100644
--- a/pkgs/games/cockatrice/default.nix
+++ b/pkgs/games/cockatrice/default.nix
@@ -22,7 +22,7 @@ mkDerivation rec {
   meta = {
     homepage = "https://github.com/Cockatrice/Cockatrice";
     description = "A cross-platform virtual tabletop for multiplayer card games";
-    license = lib.licenses.gpl2;
+    license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [ evanjs ];
     platforms = with lib.platforms; linux;
   };
