From: =?utf-8?q?=D0=A1=D1=83=D1=85=D0=B0=D1=80=D0=B8=D0=BA?= <65870+suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/audio/carla/default.nix
Date: Sat, 12 Sep 2020 11:52:56 +0000
Message-ID: <97834.patch.a1a52ab8669a@nixpkgs.nixlore.dev>
In-Reply-To: <97834@nixpkgs.nixlore.dev>
References: <97834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97834/commits/a1a52ab8669aa4ec891b555d924c8cd727cf3b48
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Doron Behar <doron.behar@gmail.com>
---
 pkgs/applications/audio/carla/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/carla/default.nix b/pkgs/applications/audio/carla/default.nix
index 497d5f4a37d5..919023c58423 100644
--- a/pkgs/applications/audio/carla/default.nix
+++ b/pkgs/applications/audio/carla/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub, alsaLib, file, fluidsynth, ffmpeg_3, jack2
+{ stdenv, fetchFromGitHub, alsaLib, file, fluidsynth, ffmpeg, jack2
 , libX11, libXcursor, libXext, freetype
 , liblo, libpulseaudio, libsndfile, pkgconfig, python3Packages
 , which, withFrontend ? true
