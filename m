From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] xdg-desktop-portal: add myself as maintainer
Date: Mon, 10 Apr 2023 21:53:43 +0000
Message-ID: <225643.patch.34b1b539925b@nixpkgs.nixlore.dev>
In-Reply-To: <225643@nixpkgs.nixlore.dev>
References: <225643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225643/commits/34b1b539925be06968a816a45407baf6a3ee8b48
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/xdg-desktop-portal/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/xdg-desktop-portal/default.nix b/pkgs/development/libraries/xdg-desktop-portal/default.nix
index e05834a9e792..0493e9dbec5c 100644
--- a/pkgs/development/libraries/xdg-desktop-portal/default.nix
+++ b/pkgs/development/libraries/xdg-desktop-portal/default.nix
@@ -105,7 +105,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = with lib; {
     description = "Desktop integration portals for sandboxed apps";
     license = licenses.lgpl2Plus;
-    maintainers = with maintainers; [ ];
+    maintainers = with maintainers; [ getchoo ];
     platforms = platforms.linux;
   };
 })
