From: "Zoe Roux" <zoe.roux@zoriya.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update youtube-music
Date: Mon, 09 Oct 2023 10:05:10 +0000
Message-ID: <259958.patch.521a2f654451@nixpkgs.nixlore.dev>
In-Reply-To: <259958@nixpkgs.nixlore.dev>
References: <259958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259958/commits/521a2f65445111881302e2eb3879b30eeff3d046
X-GitHub-Login: zoriya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/youtube-music/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/youtube-music/default.nix b/pkgs/applications/audio/youtube-music/default.nix
index d6313c6bd84f..170180ed2567 100644
--- a/pkgs/applications/audio/youtube-music/default.nix
+++ b/pkgs/applications/audio/youtube-music/default.nix
@@ -2,11 +2,11 @@
 
 let
   pname = "youtube-music";
-  version = "1.20.0";
+  version = "2.0.3";
 
   src = fetchurl {
     url = "https://github.com/th-ch/youtube-music/releases/download/v${version}/YouTube-Music-${version}.AppImage";
-    hash = "sha256-eTPWLD9KUs2ZsLbYRkknnx5uDyrNSbFHPyv6gU+wL/c=";
+    hash = "sha256-VqAKhdo7dqge1k1VUZYGOIxt2RsgMT8IOV5rMJxqzcc=";
   };
 
   appimageContents = appimageTools.extract { inherit pname version src; };
