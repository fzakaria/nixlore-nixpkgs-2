From: "loucass003" <loucass003@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Fix duplicate import
Date: Sun, 02 May 2021 13:15:34 +0000
Message-ID: <121509.patch.00e67eb9c8b5@nixpkgs.nixlore.dev>
In-Reply-To: <121509@nixpkgs.nixlore.dev>
References: <121509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121509/commits/00e67eb9c8b58e0f94689a446245b63454e2bdce
X-GitHub-Login: loucass003
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/looking-glass-client/default.nix             | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/looking-glass-client/default.nix b/pkgs/applications/virtualization/looking-glass-client/default.nix
index 6d2096cddf2b..1aca80dbb938 100644
--- a/pkgs/applications/virtualization/looking-glass-client/default.nix
+++ b/pkgs/applications/virtualization/looking-glass-client/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, cmake, pkg-config, SDL2, SDL2_ttf, spice-protocol, wayland-protocols
+{ lib, stdenv, fetchFromGitHub, cmake, pkg-config, SDL2, SDL2_ttf, spice-protocol
 , fontconfig, libX11, freefont_ttf, nettle, libpthreadstubs, libXau, libXdmcp
 , libXi, libXext, wayland, wayland-protocols, libffi, libGLU, libXScrnSaver
 , expat, libbfd
