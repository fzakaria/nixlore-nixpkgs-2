From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] enlightenment.efl: use pkg-config instead of the alias pkgconfig
Date: Sun, 11 Oct 2020 11:33:51 +0000
Message-ID: <100228.patch.38a1e2f7ee61@nixpkgs.nixlore.dev>
In-Reply-To: <100228@nixpkgs.nixlore.dev>
References: <100228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100228/commits/38a1e2f7ee61f37223088aeb521fbd29a856bc9c
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/enlightenment/efl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/enlightenment/efl/default.nix b/pkgs/desktops/enlightenment/efl/default.nix
index f6cf36a19bce..11b1c1eace46 100644
--- a/pkgs/desktops/enlightenment/efl/default.nix
+++ b/pkgs/desktops/enlightenment/efl/default.nix
@@ -2,7 +2,7 @@
 , fetchurl
 , meson
 , ninja
-, pkgconfig
+, pkg-config
 , SDL2
 , alsaLib
 , bullet
@@ -65,7 +65,7 @@ stdenv.mkDerivation rec {
     meson
     ninja
     gtk3
-    pkgconfig
+    pkg-config
     check
   ];
 
