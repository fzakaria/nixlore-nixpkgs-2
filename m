From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] eww: add legendofmiracles as a maintainer
Date: Tue, 26 Oct 2021 18:10:26 +0000
Message-ID: <143037.patch.d561156d719f@nixpkgs.nixlore.dev>
In-Reply-To: <143037@nixpkgs.nixlore.dev>
References: <143037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143037/commits/d561156d719ff0e28084af815ef63e55cc627613
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: legendofmiracles <30902201+legendofmiracles@users.noreply.github.com>
---
 pkgs/applications/window-managers/eww/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/window-managers/eww/default.nix b/pkgs/applications/window-managers/eww/default.nix
index c96ddcbaf21e..08160690dcbc 100644
--- a/pkgs/applications/window-managers/eww/default.nix
+++ b/pkgs/applications/window-managers/eww/default.nix
@@ -38,6 +38,6 @@ rustPlatform.buildRustPackage rec {
     description = "ElKowars wacky widgets";
     homepage = "https://github.com/elkowar/eww";
     license = licenses.mit;
-    maintainers = with maintainers; [ figsoda ];
+    maintainers = with maintainers; [ figsoda legendofmiracles ];
   };
 }
