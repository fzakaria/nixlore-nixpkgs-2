From: "Travis Whitton" <tinymountain@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Update pkgs/games/ags/default.nix
Date: Wed, 24 Feb 2021 00:17:08 +0000
Message-ID: <114190.patch.39ceef0089a6@nixpkgs.nixlore.dev>
In-Reply-To: <114190@nixpkgs.nixlore.dev>
References: <114190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114190/commits/39ceef0089a6bd7109bb61da9fc0e2c1b5ebb985
X-GitHub-Login: tmountain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Guillaume Girol <symphorien@users.noreply.github.com>
---
 pkgs/games/ags/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/ags/default.nix b/pkgs/games/ags/default.nix
index eaeaba502476..a81e20273e0f 100644
--- a/pkgs/games/ags/default.nix
+++ b/pkgs/games/ags/default.nix
@@ -69,7 +69,7 @@ stdenv.mkDerivation rec {
   preConfigure = ''
     mkdir -p _deps
     cp -a $libAllegro _deps/allegro_content-src
-    cp -a $libOgg _deps/ogg_content-src
+    cp -a ${libogg.src} _deps/ogg_content-src
     cp -a $libVorbis _deps/vorbis_content-src
     cp -a $libTheora _deps/theora_content-src
     chmod -R +w _deps/allegro_content-src
