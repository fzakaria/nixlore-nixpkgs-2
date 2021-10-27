From: "Tristan Gosselin-Hane" <starcraft66@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] multimc: change license to asl20
Date: Wed, 27 Oct 2021 19:06:32 +0000
Message-ID: <143212.patch.27db642c6508@nixpkgs.nixlore.dev>
In-Reply-To: <143212@nixpkgs.nixlore.dev>
References: <143212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143212/commits/27db642c6508320584d8b69d5e8141cb6b844018
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9a8f5b712fa5beb86659dd1f2d0a830c16f4cfc9)
---
 pkgs/games/multimc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/multimc/default.nix b/pkgs/games/multimc/default.nix
index aa32efaa9402..7ccafd2b8600 100644
--- a/pkgs/games/multimc/default.nix
+++ b/pkgs/games/multimc/default.nix
@@ -43,7 +43,7 @@ in mkDerivation rec {
       Allows you to have multiple, separate instances of Minecraft (each with their own mods, texture packs, saves, etc) and helps you manage them and their associated options with a simple interface.
     '';
     platforms = platforms.linux;
-    license = licenses.lgpl21Plus;
+    license = licenses.asl20;
     maintainers = with maintainers; [ cleverca22 starcraft66 ];
   };
 }
