From: "Guillaume Cugnet" <82266037+legrec14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] exodus: 21.1.18 -> 21.8.19
Date: Sat, 28 Aug 2021 15:21:07 +0000
Message-ID: <136038.patch.0f661bdef218@nixpkgs.nixlore.dev>
In-Reply-To: <136038@nixpkgs.nixlore.dev>
References: <136038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136038/commits/0f661bdef2186725f98e93d7c05ea54f25c97f3a
X-GitHub-Login: gcugnet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8a1d57f6d798331074ad39dfe568fd3472543214)
---
 pkgs/applications/blockchains/exodus/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/blockchains/exodus/default.nix b/pkgs/applications/blockchains/exodus/default.nix
index 72af1af9536d..177d2a3323f9 100644
--- a/pkgs/applications/blockchains/exodus/default.nix
+++ b/pkgs/applications/blockchains/exodus/default.nix
@@ -4,11 +4,11 @@ cups, vivaldi-ffmpeg-codecs, libpulseaudio, at-spi2-core, libxkbcommon, mesa }:
 
 stdenv.mkDerivation rec {
   pname = "exodus";
-  version = "21.1.18";
+  version = "21.8.19";
 
   src = fetchurl {
     url = "https://downloads.exodus.io/releases/${pname}-linux-x64-${version}.zip";
-    sha256 = "sha256-cc0m1gOwIY4M0ljSSdj8WaQfU/ikGI1Zlf8gGDdht4Q=";
+    sha256 = "1ssacadx5hdxq0cljb869ds3d11i4fyy3qd5hzh8wk5mlpdnba6k";
   };
 
   sourceRoot = ".";
@@ -49,6 +49,7 @@ stdenv.mkDerivation rec {
       xorg.libXfixes
       xorg.libXi
       xorg.libXrender
+      xorg.libxshmfence
       xorg.libXtst
       xorg_sys_opengl
       util-linux
