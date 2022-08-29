From: "Evan Petousis" <evan@petousis.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] yabai: fix multiline meta.description string
Date: Mon, 29 Aug 2022 07:42:28 +0000
Message-ID: <188781.patch.4be5cc95251e@nixpkgs.nixlore.dev>
In-Reply-To: <188781@nixpkgs.nixlore.dev>
References: <188781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188781/commits/4be5cc95251ef00f518d7b468641fc3b441f9e98
X-GitHub-Login: epetousis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/yabai/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/os-specific/darwin/yabai/default.nix b/pkgs/os-specific/darwin/yabai/default.nix
index bbab2fa8a961..c450fe3d90e4 100644
--- a/pkgs/os-specific/darwin/yabai/default.nix
+++ b/pkgs/os-specific/darwin/yabai/default.nix
@@ -22,9 +22,7 @@ stdenv.mkDerivation rec {
   '';
 
   meta = with lib; {
-    description = ''
-      A tiling window manager for macOS based on binary space partitioning
-    '';
+    description = "A tiling window manager for macOS based on binary space partitioning";
     homepage = "https://github.com/koekeishiya/yabai";
     platforms = platforms.darwin;
     maintainers = with maintainers; [ cmacrae shardy ];
