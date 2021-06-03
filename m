From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/games/liquidwar/default.nix
Date: Thu, 03 Jun 2021 10:48:05 +0000
Message-ID: <125480.patch.ced07f41360e@nixpkgs.nixlore.dev>
In-Reply-To: <125480@nixpkgs.nixlore.dev>
References: <125480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125480/commits/ced07f41360e3b40fc9f60a1c9f909a73d597e1e
X-GitHub-Login: polygon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/liquidwar/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/liquidwar/default.nix b/pkgs/games/liquidwar/default.nix
index 66ad919c51ed..827c7d696c77 100644
--- a/pkgs/games/liquidwar/default.nix
+++ b/pkgs/games/liquidwar/default.nix
@@ -4,7 +4,7 @@
 , SDL, SDL_image, SDL_mixer, SDL_ttf
 , curl, sqlite, libtool, readline
 , libogg, libvorbis, libcaca, csound, cunit
-, pkg-config } :
+, pkg-config }:
 
 stdenv.mkDerivation rec {
   pname = "liquidwar6";
