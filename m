From: "Alexandre Acebedo" <alexandre@acebedo.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Update pkgs/applications/networking/instant-messengers/teams-for-linux/default.nix
Date: Wed, 30 Nov 2022 20:13:22 +0000
Message-ID: <203796.patch.705c8165c8d5@nixpkgs.nixlore.dev>
In-Reply-To: <203796@nixpkgs.nixlore.dev>
References: <203796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203796/commits/705c8165c8d5ad69a4dc732d93f804603f7dd4ba
X-GitHub-Login: aacebedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 .../networking/instant-messengers/teams-for-linux/default.nix   | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/teams-for-linux/default.nix b/pkgs/applications/networking/instant-messengers/teams-for-linux/default.nix
index 4e4e7b44a97a..f6c29361f765 100644
--- a/pkgs/applications/networking/instant-messengers/teams-for-linux/default.nix
+++ b/pkgs/applications/networking/instant-messengers/teams-for-linux/default.nix
@@ -32,7 +32,7 @@ appimageTools.wrapType2 rec {
     description = "An unofficial Microsoft Teams client";
     homepage = "https://github.com/IsmaelMartinez/teams-for-linux";
     license = licenses.gpl3;
-    sourceProvenance = with sourceTypes; [ fromSource ];
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     platforms = platforms.linux;
     maintainers = [ maintainers.aacebedo ];
   };
