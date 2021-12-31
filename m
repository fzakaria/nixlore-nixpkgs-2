From: "Joshua Fern" <JoshuaFern@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] remove pulseaudio from pulseSupport optional
Date: Fri, 31 Dec 2021 13:45:22 +0000
Message-ID: <152936.patch.96ade2d878f2@nixpkgs.nixlore.dev>
In-Reply-To: <152936@nixpkgs.nixlore.dev>
References: <152936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152936/commits/96ade2d878f237af5c3b62dbd166580fd30d2fb4
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/misc/emulators/citra/base.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/emulators/citra/base.nix b/pkgs/misc/emulators/citra/base.nix
index 709d05e2b4cd..e6c2a4454ed5 100644
--- a/pkgs/misc/emulators/citra/base.nix
+++ b/pkgs/misc/emulators/citra/base.nix
@@ -7,7 +7,7 @@
 , fdkSupport       ? true,                                fdk_aac
 , jackaudioSupport ? true,                                libjack2
 , onlineSupport    ? true
-, pulseSupport     ? config.pulseaudio or stdenv.isLinux, libpulseaudio
+, pulseSupport     ? stdenv.isLinux, libpulseaudio
 , sndioSupport     ? true,                                sndio
 , udevSupport      ? stdenv.isLinux,                      udev
 }:
