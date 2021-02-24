From: "Travis Whitton" <tinymountain@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Update pkgs/games/ags/default.nix
Date: Wed, 24 Feb 2021 00:17:07 +0000
Message-ID: <114190.patch.b609cdfc7e32@nixpkgs.nixlore.dev>
In-Reply-To: <114190@nixpkgs.nixlore.dev>
References: <114190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114190/commits/b609cdfc7e32a74d73fe0faadcaea7ba1ca4d17a
X-GitHub-Login: tmountain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/games/ags/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/games/ags/default.nix b/pkgs/games/ags/default.nix
index 2b3bdc161a8a..eaeaba502476 100644
--- a/pkgs/games/ags/default.nix
+++ b/pkgs/games/ags/default.nix
@@ -78,7 +78,6 @@ stdenv.mkDerivation rec {
     chmod -R +w _deps/theora_content-src
   '';
 
-  enableParallelBuilding = true;
   nativeBuildInputs = [ cmake pkg-config ];
   buildInputs = [ alsaLib dumb libjack2 libogg SDL2 libtheora libvorbis libXext libXxf86vm libX11 ];
 
