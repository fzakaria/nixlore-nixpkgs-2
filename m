From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] baresip: Build the GTK module
Date: Sun, 11 Sep 2022 19:26:23 +0000
Message-ID: <190830.patch.f7723d082d21@nixpkgs.nixlore.dev>
In-Reply-To: <190830@nixpkgs.nixlore.dev>
References: <190830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190830/commits/f7723d082d210bb0e7454f4487d379294997fac2
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/baresip/default.nix          | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/networking/instant-messengers/baresip/default.nix b/pkgs/applications/networking/instant-messengers/baresip/default.nix
index 0644b431cc87..e310b2c0ba61 100644
--- a/pkgs/applications/networking/instant-messengers/baresip/default.nix
+++ b/pkgs/applications/networking/instant-messengers/baresip/default.nix
@@ -8,6 +8,7 @@
 , pkg-config
 , gst_all_1
 , cairo
+, gtk3
 , mpg123
 , alsa-lib
 , SDL2
@@ -42,6 +43,7 @@ stdenv.mkDerivation rec {
     libre
     librem
     cairo
+    gtk3
     mpg123
     alsa-lib
     SDL2
@@ -75,6 +77,7 @@ stdenv.mkDerivation rec {
     "USE_FFMPEG=1"
     "USE_GSM=1"
     "USE_GST1=1"
+    "USE_GTK=1"
     "USE_L16=1"
     "USE_MPG123=1"
     "USE_OSS=1"
