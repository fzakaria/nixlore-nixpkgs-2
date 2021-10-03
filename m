From: "almostnobody" <1583339+almostnobody@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] fix license to lib.licenses.unfree
Date: Sun, 03 Oct 2021 15:20:55 +0000
Message-ID: <140386.patch.1b3f31f56ed1@nixpkgs.nixlore.dev>
In-Reply-To: <140386@nixpkgs.nixlore.dev>
References: <140386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140386/commits/1b3f31f56ed1f0388756e079b524850e4b37f664
X-GitHub-Login: almostnobody
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/kodi-packages/elementum/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/video/kodi-packages/elementum/default.nix b/pkgs/applications/video/kodi-packages/elementum/default.nix
index 02afd3d46a52..f6b4196b85c2 100644
--- a/pkgs/applications/video/kodi-packages/elementum/default.nix
+++ b/pkgs/applications/video/kodi-packages/elementum/default.nix
@@ -47,7 +47,7 @@ buildKodiAddon rec {
   meta = with lib; {
     homepage = "https://elementumorg.github.io/";
     description = "Elementum addon is an addon for Kodi, that manages your virtual library, syncs with your Trakt account .";
-    license = licenses.gpl2;
+    license = lib.licenses.unfree;
     maintainers = with maintainers; [ almostnobody ];
   };
 }
