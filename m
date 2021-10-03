From: "Ivan" <ivan.d.balashov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] fix maintainers
Date: Sun, 03 Oct 2021 15:20:54 +0000
Message-ID: <140386.patch.4a01034fd0dc@nixpkgs.nixlore.dev>
In-Reply-To: <140386@nixpkgs.nixlore.dev>
References: <140386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140386/commits/4a01034fd0dc7eeb27be1af86f7f0da22d4ba6be
X-GitHub-Login: almostnobody
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/kodi-packages/elementum/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/video/kodi-packages/elementum/default.nix b/pkgs/applications/video/kodi-packages/elementum/default.nix
index ca460d68b5c2..02afd3d46a52 100644
--- a/pkgs/applications/video/kodi-packages/elementum/default.nix
+++ b/pkgs/applications/video/kodi-packages/elementum/default.nix
@@ -48,6 +48,6 @@ buildKodiAddon rec {
     homepage = "https://elementumorg.github.io/";
     description = "Elementum addon is an addon for Kodi, that manages your virtual library, syncs with your Trakt account .";
     license = licenses.gpl2;
-    maintainers = almostnobody;
+    maintainers = with maintainers; [ almostnobody ];
   };
 }
