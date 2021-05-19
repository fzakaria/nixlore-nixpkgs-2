From: =?utf-8?q?Daniel_=C8=98erb=C4=83nescu?= <daniel@serbanescu.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome-podcasts: removed cmake from dependencies
Date: Wed, 19 May 2021 04:34:24 +0000
Message-ID: <123623.patch.8990f68de32d@nixpkgs.nixlore.dev>
In-Reply-To: <123623@nixpkgs.nixlore.dev>
References: <123623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123623/commits/8990f68de32d5a18d019d3845f2c8b536057e0ff
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/gnome-podcasts/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/audio/gnome-podcasts/default.nix b/pkgs/applications/audio/gnome-podcasts/default.nix
index 710110c8172e..a053dda46a3b 100644
--- a/pkgs/applications/audio/gnome-podcasts/default.nix
+++ b/pkgs/applications/audio/gnome-podcasts/default.nix
@@ -8,7 +8,6 @@
 , python3
 , pkg-config
 , glib
-, cmake
 , libhandy
 , gtk3
 , appstream-glib
@@ -53,7 +52,6 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     appstream-glib
-    cmake
     desktop-file-utils
     glib
     gtk3
