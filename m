From: "Bryton Hall" <email@bryton.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jellyfin-media-player: add aarch64-linux platform
Date: Sun, 25 Jun 2023 06:47:12 +0000
Message-ID: <239700.patch.3a3654c83678@nixpkgs.nixlore.dev>
In-Reply-To: <239700@nixpkgs.nixlore.dev>
References: <239700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239700/commits/3a3654c83678de3fbe59bca88483a5bb2b435f0b
X-GitHub-Login: hall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/jellyfin-media-player/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/video/jellyfin-media-player/default.nix b/pkgs/applications/video/jellyfin-media-player/default.nix
index e781f80e4556..5c26d20eda98 100644
--- a/pkgs/applications/video/jellyfin-media-player/default.nix
+++ b/pkgs/applications/video/jellyfin-media-player/default.nix
@@ -99,7 +99,7 @@ mkDerivation rec {
     homepage = "https://github.com/jellyfin/jellyfin-media-player";
     description = "Jellyfin Desktop Client based on Plex Media Player";
     license = with licenses; [ gpl2Only mit ];
-    platforms = [ "x86_64-linux" "x86_64-darwin" ];
+    platforms = [ "aarch64-linux" "x86_64-linux" "x86_64-darwin" ];
     maintainers = with maintainers; [ jojosch kranzes ];
     mainProgram = "jellyfinmediaplayer";
   };
