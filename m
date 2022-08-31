From: =?utf-8?q?Michal_Min=C3=A1=C5=99?= <mm@michojel.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] pano: corrected license to gpl2Plus
Date: Wed, 31 Aug 2022 09:41:44 +0000
Message-ID: <189091.patch.2e8ca7dba306@nixpkgs.nixlore.dev>
In-Reply-To: <189091@nixpkgs.nixlore.dev>
References: <189091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189091/commits/2e8ca7dba3064d97527a3470772930449e2300d8
X-GitHub-Login: michojel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

based on: https://github.com/oae/gnome-shell-pano/commit/d727754349769278dde2d025c20e686d03f404b6

Signed-off-by: Michal Minář <mm@michojel.cz>
---
 pkgs/desktops/gnome/extensions/pano/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/gnome/extensions/pano/default.nix b/pkgs/desktops/gnome/extensions/pano/default.nix
index d1df88cf967f..87371a305181 100644
--- a/pkgs/desktops/gnome/extensions/pano/default.nix
+++ b/pkgs/desktops/gnome/extensions/pano/default.nix
@@ -109,7 +109,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "Next-gen Clipboard Manager for Gnome Shell";
-    license = licenses.gpl2Only;
+    license = licenses.gpl2Plus;
     platforms = platforms.linux;
     maintainers = [ maintainers.michojel ];
     homepage = "https://github.com/oae/gnome-shell-pano";
