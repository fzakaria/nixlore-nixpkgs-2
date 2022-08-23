From: "Martino Fontana" <tinozzo123@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] appimage-run: add vulkan-loader and libpulseaudio
Date: Tue, 23 Aug 2022 15:37:46 +0000
Message-ID: <188041.patch.18a921164008@nixpkgs.nixlore.dev>
In-Reply-To: <188041@nixpkgs.nixlore.dev>
References: <188041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188041/commits/18a921164008757a3da16aa0a940e6f06be62ad9
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/appimage/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/appimage/default.nix b/pkgs/build-support/appimage/default.nix
index 17d5bca65669..6d4dbfbe421b 100644
--- a/pkgs/build-support/appimage/default.nix
+++ b/pkgs/build-support/appimage/default.nix
@@ -156,11 +156,13 @@ rec {
       wayland
       mesa
       libxkbcommon
+      vulkan-loader
 
       flac
       freeglut
       libjpeg
       libpng12
+      libpulseaudio
       libsamplerate
       libmikmod
       libtheora
