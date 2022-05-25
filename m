From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Wed, 25 May 2022 12:07:08 +0000
Message-ID: <174492.patch.87717cc8c571@nixpkgs.nixlore.dev>
In-Reply-To: <174492@nixpkgs.nixlore.dev>
References: <174492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174492/commits/87717cc8c5710a5846bf82d5a148b14d1eba6432
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/wayland/sov/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/tools/wayland/sov/default.nix b/pkgs/tools/wayland/sov/default.nix
index 3cbdc4fc8144..260311c07a76 100644
--- a/pkgs/tools/wayland/sov/default.nix
+++ b/pkgs/tools/wayland/sov/default.nix
@@ -1,7 +1,6 @@
 { lib, stdenv, fetchFromGitHub
 , meson, pkg-config, wayland-scanner, ninja
 , wayland, wayland-protocols, freetype,
-...
 }:
 
 stdenv.mkDerivation rec {
@@ -16,7 +15,7 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ meson pkg-config wayland-scanner ninja ];
-  buildInputs = [ wayland wayland-protocols freetype];
+  buildInputs = [ wayland wayland-protocols freetype ];
 
   meta = with lib; {
     description = "An overlay that shows schemas for all workspaces to make navigation in sway easier.";
