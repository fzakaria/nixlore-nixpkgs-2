From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] glmark2: remove unused xorg.libxcb input
Date: Mon, 27 Feb 2023 10:40:19 +0000
Message-ID: <218591.patch.ff16fdc2badc@nixpkgs.nixlore.dev>
In-Reply-To: <218591@nixpkgs.nixlore.dev>
References: <218591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218591/commits/ff16fdc2badc6448767fea28671536503868192b
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

X11 flavors work fine without it.
---
 pkgs/tools/graphics/glmark2/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/graphics/glmark2/default.nix b/pkgs/tools/graphics/glmark2/default.nix
index 32ed2eb8c561..636b91bf9076 100644
--- a/pkgs/tools/graphics/glmark2/default.nix
+++ b/pkgs/tools/graphics/glmark2/default.nix
@@ -34,7 +34,6 @@ stdenv.mkDerivation rec {
   buildInputs = [
     libjpeg
     libpng
-    xorg.libxcb
     libX11
     libdrm
     udev
