From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] gamehub:fix typo
Date: Wed, 07 Oct 2020 14:03:57 +0000
Message-ID: <99957.patch.6c724ad4a4b3@nixpkgs.nixlore.dev>
In-Reply-To: <99957@nixpkgs.nixlore.dev>
References: <99957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99957/commits/6c724ad4a4b348a5b4789ab02b3c463794b5ff3e
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/games/gamehub/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/gamehub/default.nix b/pkgs/games/gamehub/default.nix
index 0dbeafe4f788..c891cf36cbab 100644
--- a/pkgs/games/gamehub/default.nix
+++ b/pkgs/games/gamehub/default.nix
@@ -53,7 +53,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "All your games in one place";
     homepage = "https://tkashkin.tk/projects/gamehub/";
-    mantainers = with mantainers; [ pasqui23 ];
+    mantainers = with maintainers; [ pasqui23 ];
     license = with licenses; [ gpl3Only ];
     platforms = with platforms; [ linux ];
   };
