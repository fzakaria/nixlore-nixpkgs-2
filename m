From: =?utf-8?q?Fabian_M=C3=B6ller?= <fabianm88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] plex-media-player: add meta.mainProgram
Date: Mon, 24 Jan 2022 13:14:51 +0000
Message-ID: <156512.patch.d771cfe971d9@nixpkgs.nixlore.dev>
In-Reply-To: <156512@nixpkgs.nixlore.dev>
References: <156512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156512/commits/d771cfe971d95ec0c4221d8ea14abafa0c351bde
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/plex-media-player/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/video/plex-media-player/default.nix b/pkgs/applications/video/plex-media-player/default.nix
index 576762ad9e09..34b6eb9c2862 100644
--- a/pkgs/applications/video/plex-media-player/default.nix
+++ b/pkgs/applications/video/plex-media-player/default.nix
@@ -46,5 +46,6 @@ in mkDerivation rec {
     license = licenses.gpl2;
     maintainers = with maintainers; [ b4dm4n ];
     homepage = "https://plex.tv";
+    mainProgram = "plexmediaplayer";
   };
 }
