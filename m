From: "Cole Helbling" <cole.e.helbling@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] aws-workspaces: libusb -> libusb1
Date: Fri, 24 Mar 2023 22:26:44 +0000
Message-ID: <222963.patch.27b9b54fe874@nixpkgs.nixlore.dev>
In-Reply-To: <222963@nixpkgs.nixlore.dev>
References: <222963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222963/commits/27b9b54fe8743e237cec3baa039353e41cbae565
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/networking/remote/aws-workspaces/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/remote/aws-workspaces/default.nix b/pkgs/applications/networking/remote/aws-workspaces/default.nix
index 984dd3e90958..a5933d105f47 100644
--- a/pkgs/applications/networking/remote/aws-workspaces/default.nix
+++ b/pkgs/applications/networking/remote/aws-workspaces/default.nix
@@ -1,6 +1,6 @@
 { stdenv, lib
 , makeWrapper, dpkg, fetchurl, autoPatchelfHook
-, curl, libkrb5, lttng-ust, libpulseaudio, gtk3, openssl_1_1, icu70, webkitgtk, librsvg, gdk-pixbuf, libsoup, glib-networking, graphicsmagick_q16, libva, libusb, hiredis
+, curl, libkrb5, lttng-ust, libpulseaudio, gtk3, openssl_1_1, icu70, webkitgtk, librsvg, gdk-pixbuf, libsoup, glib-networking, graphicsmagick_q16, libva, libusb1, hiredis
 }:
 
 stdenv.mkDerivation rec {
@@ -41,7 +41,7 @@ stdenv.mkDerivation rec {
     glib-networking
     graphicsmagick_q16
     hiredis
-    libusb
+    libusb1
     libva
   ];
 
