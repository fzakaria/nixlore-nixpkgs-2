From: "davidak" <git@davidak.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] appimage-env: remove xorg.libxshmfence
Date: Mon, 03 Oct 2022 14:32:12 +0000
Message-ID: <194230.patch.2d605e1557d1@nixpkgs.nixlore.dev>
In-Reply-To: <194230@nixpkgs.nixlore.dev>
References: <194230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194230/commits/2d605e1557d1064c25ca121b11fb8ade4b60e0b2
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

was needed for apple-music-electron which is now EOL
---
 pkgs/build-support/appimage/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/build-support/appimage/default.nix b/pkgs/build-support/appimage/default.nix
index bcda40c800fa..82dbfd32c045 100644
--- a/pkgs/build-support/appimage/default.nix
+++ b/pkgs/build-support/appimage/default.nix
@@ -204,7 +204,6 @@ rec {
       # libraries not on the upstream include list, but nevertheless expected
       # by at least one appimage
       libtool.lib # for Synfigstudio
-      xorg.libxshmfence # for apple-music-electron
       at-spi2-core
     ];
   };
