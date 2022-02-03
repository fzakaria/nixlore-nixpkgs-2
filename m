From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] GameHub: better description from @AnsersonTorres
Date: Thu, 03 Feb 2022 21:32:25 +0000
Message-ID: <158044.patch.e4c6c49cf740@nixpkgs.nixlore.dev>
In-Reply-To: <158044@nixpkgs.nixlore.dev>
References: <158044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158044/commits/e4c6c49cf7406e4e7f973488ca60cc7744d4c0da
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Anderson Torres <torres.anderson.85@protonmail.com>
---
 pkgs/games/gamehub/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/gamehub/default.nix b/pkgs/games/gamehub/default.nix
index b22446b80abc..87796d58c732 100644
--- a/pkgs/games/gamehub/default.nix
+++ b/pkgs/games/gamehub/default.nix
@@ -54,7 +54,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     homepage = "https://tkashkin.github.io/projects/gamehub";
-    description = "All your games in one place";
+    description = "Unified library for all your games";
     longDescription = ''
       GameHub is a unified library for all your games. It allows you to store
       your games from different platforms into one program to make it easier
