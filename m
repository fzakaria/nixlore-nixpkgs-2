From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yandex-music: 5.129.0 -> 5.131.0
Date: Sat, 12 Dec 2026 20:19:12 +0000
Message-ID: <601523.patch.a9022ae3af76@nixpkgs.nixlore.dev>
In-Reply-To: <601523@nixpkgs.nixlore.dev>
References: <601523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601523/commits/a9022ae3af76dd69a0f8c8fbc1b28f28caf79cf4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yandex-music/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yandex-music/package.nix b/pkgs/by-name/ya/yandex-music/package.nix
index a0e36bfcdfb4..7538b48d5698 100644
--- a/pkgs/by-name/ya/yandex-music/package.nix
+++ b/pkgs/by-name/ya/yandex-music/package.nix
@@ -10,16 +10,16 @@
   _7zz,
 }:
 let
-  version = "5.129.0";
+  version = "5.131.0";
 
   linuxSrc = fetchurl {
     url = "https://desktop.app.music.yandex.net/stable/Yandex_Music_amd64_${version}.deb";
-    hash = "sha256-5IyDdmXUwwBWrJhvEgM7KtkKqDfwrLZCudqOF8WVVog=";
+    hash = "sha256-7dr0g4Ylw8BmO1hsyrtxNoomt3GGq6Fh3bAnXK/6EVM=";
   };
 
   darwinSrc = fetchurl {
     url = "https://desktop.app.music.yandex.net/stable/Yandex_Music_universal_${version}.dmg";
-    hash = "sha256-Pyb+IlnMCkAfDnQShh5b7vK31HEQ2IPFAMfiZmy1mAM=";
+    hash = "sha256-c6sCfK8Dj40mPCCan4bFdjIw35vYYfPVwJbmmZR/a2c=";
   };
 in
 stdenvNoCC.mkDerivation {
