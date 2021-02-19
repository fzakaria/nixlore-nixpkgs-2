From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 094/100] steam-run-native: use ffmpeg instead of libav
Date: Fri, 19 Feb 2021 14:09:56 +0000
Message-ID: <113686.patch.ce3a2d457552@nixpkgs.nixlore.dev>
In-Reply-To: <113686@nixpkgs.nixlore.dev>
References: <113686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113686/commits/ce3a2d457552de05c84252f1069a62bbdb42f5e0
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 83e82c1caffe00b7b19996217db2610c72841de6)
---
 pkgs/games/steam/fhsenv.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/steam/fhsenv.nix b/pkgs/games/steam/fhsenv.nix
index 87acb7a97188..8d85e6f2a2b7 100644
--- a/pkgs/games/steam/fhsenv.nix
+++ b/pkgs/games/steam/fhsenv.nix
@@ -156,7 +156,7 @@ in buildFHSUserEnv rec {
     SDL2
     libusb1
     dbus-glib
-    libav
+    ffmpeg
     atk
     # Only libraries are needed from those two
     libudev0-shim
