From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencpn: unalias epoxy
Date: Wed, 29 Jun 2022 20:02:45 +0000
Message-ID: <179612.patch.1419d299069d@nixpkgs.nixlore.dev>
In-Reply-To: <179612@nixpkgs.nixlore.dev>
References: <179612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179612/commits/1419d299069dfcdc1c34871128456b774b5db5b8
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/opencpn/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/opencpn/default.nix b/pkgs/applications/misc/opencpn/default.nix
index 1e726f81bfb1..17553c6121ea 100644
--- a/pkgs/applications/misc/opencpn/default.nix
+++ b/pkgs/applications/misc/opencpn/default.nix
@@ -4,7 +4,6 @@
 , cmake
 , curl
 , dbus
-, epoxy
 , fetchFromGitHub
 , flac
 , gtk3
@@ -13,6 +12,7 @@
 , libarchive
 , libdatrie
 , libelf
+, libepoxy
 , libexif
 , libogg
 , libopus
@@ -54,7 +54,6 @@ stdenv.mkDerivation rec {
     at-spi2-core
     curl
     dbus
-    epoxy
     flac
     gtk3
     jasper
@@ -62,6 +61,7 @@ stdenv.mkDerivation rec {
     libarchive
     libdatrie
     libelf
+    libepoxy
     libexif
     libogg
     libopus
