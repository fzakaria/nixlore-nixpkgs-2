From: "dan4ik" <6057430gu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/20] fixed tonelib-gfx
Date: Sat, 26 Jun 2021 02:56:26 +0000
Message-ID: <128164.patch.082131efbf8e@nixpkgs.nixlore.dev>
In-Reply-To: <128164@nixpkgs.nixlore.dev>
References: <128164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128164/commits/082131efbf8e7d3dc475ca16dd7dfd7838bf1145
X-GitHub-Login: dan4ik605743
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/tonelib-gfx/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/tonelib-gfx/default.nix b/pkgs/applications/audio/tonelib-gfx/default.nix
index cb29e494d241..137014508a3c 100644
--- a/pkgs/applications/audio/tonelib-gfx/default.nix
+++ b/pkgs/applications/audio/tonelib-gfx/default.nix
@@ -6,7 +6,7 @@
 , gtk3
 , glib
 , desktop-file-utils
-, alsaLib
+, alsa-lib
 , libjack2
 , harfbuzz
 , fribidi
@@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
     gtk3
     glib
     desktop-file-utils
-    alsaLib
+    alsa-lib
     libjack2
     harfbuzz
     fribidi
