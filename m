From: "Tobias Bora" <tobias.bora@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] Add OPNA2608 as a maintainer (added, among others, darwin support)
Date: Fri, 05 Nov 2021 07:33:33 +0000
Message-ID: <144708.patch.8a94dc051c69@nixpkgs.nixlore.dev>
In-Reply-To: <144708@nixpkgs.nixlore.dev>
References: <144708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144708/commits/8a94dc051c69a61e13305ca11165e4a3a18cc2cb
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/bespokesynth/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/bespokesynth/default.nix b/pkgs/applications/audio/bespokesynth/default.nix
index e9f8db1e48d0..2c2be5d8172b 100644
--- a/pkgs/applications/audio/bespokesynth/default.nix
+++ b/pkgs/applications/audio/bespokesynth/default.nix
@@ -113,7 +113,7 @@ stdenv.mkDerivation rec {
     license = with licenses; [
       gpl3Plus
     ] ++ lib.optional enableVST2 unfree;
-    maintainers = with maintainers; [ astro tobiasBora ];
+    maintainers = with maintainers; [ astro tobiasBora OPNA2608 ];
     platforms = platforms.all;
   };
 }
