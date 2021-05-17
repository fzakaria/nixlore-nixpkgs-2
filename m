From: =?utf-8?q?Eduardo_S=C3=A1nchez_Mu=C3=B1oz?= <esm@eduardosm.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gnomeExtensions.topicons-plus: set maintainer to eduardosm
Date: Mon, 17 May 2021 18:20:46 +0000
Message-ID: <123392.patch.0693e65e464b@nixpkgs.nixlore.dev>
In-Reply-To: <123392@nixpkgs.nixlore.dev>
References: <123392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123392/commits/0693e65e464bf604bd49a830a11bb4b551e84b4b
X-GitHub-Login: eduardosm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome/extensions/topicons-plus/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/gnome/extensions/topicons-plus/default.nix b/pkgs/desktops/gnome/extensions/topicons-plus/default.nix
index a8f6c7c67648..ade57905f9b0 100644
--- a/pkgs/desktops/gnome/extensions/topicons-plus/default.nix
+++ b/pkgs/desktops/gnome/extensions/topicons-plus/default.nix
@@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "Brings all icons back to the top panel, so that it's easier to keep track of apps running in the backround";
     license = licenses.gpl2Only;
-    maintainers = with maintainers; [ eperuffo ];
+    maintainers = with maintainers; [ eduardosm ];
     homepage = "https://github.com/phocean/TopIcons-plus";
   };
 }
