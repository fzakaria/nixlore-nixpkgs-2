From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] gst_all_1: use webrtc-audio-processing 1.x
Date: Sat, 05 Feb 2022 21:30:49 +0000
Message-ID: <158280.patch.5ebcbe0392a8@nixpkgs.nixlore.dev>
In-Reply-To: <158280@nixpkgs.nixlore.dev>
References: <158280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158280/commits/5ebcbe0392a804dee8a19d5b76dc1d9c02feafc1
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gstreamer/bad/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/gstreamer/bad/default.nix b/pkgs/development/libraries/gstreamer/bad/default.nix
index deece45753bc..be75ea2892db 100644
--- a/pkgs/development/libraries/gstreamer/bad/default.nix
+++ b/pkgs/development/libraries/gstreamer/bad/default.nix
@@ -20,7 +20,7 @@
 , lrdf
 , ladspaH
 , libnice
-, webrtc-audio-processing
+, webrtc-audio-processing_1
 , lilv
 , lv2
 , serd
@@ -127,7 +127,7 @@ stdenv.mkDerivation rec {
     ldacbt
     libass
     libkate
-    webrtc-audio-processing # webrtc
+    webrtc-audio-processing_1 # webrtc
     libbs2b
     libmodplug
     libmicrodns
