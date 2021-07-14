From: "Jeremy Kolb" <kjeremy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Remove unused dependencies
Date: Wed, 14 Jul 2021 13:18:13 +0000
Message-ID: <130178.patch.91fcbe8f4f14@nixpkgs.nixlore.dev>
In-Reply-To: <130178@nixpkgs.nixlore.dev>
References: <130178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130178/commits/91fcbe8f4f14356ab889d826c955075bfb70b3d6
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5f093827334ab825c8e9f9fc367ad20adbd7103a)
---
 pkgs/applications/virtualization/open-vm-tools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/virtualization/open-vm-tools/default.nix b/pkgs/applications/virtualization/open-vm-tools/default.nix
index e57de946e113..3c8c90a98a36 100644
--- a/pkgs/applications/virtualization/open-vm-tools/default.nix
+++ b/pkgs/applications/virtualization/open-vm-tools/default.nix
@@ -1,8 +1,8 @@
-{ stdenv, lib, fetchFromGitHub, makeWrapper, autoreconfHook, fetchpatch,
+{ stdenv, lib, fetchFromGitHub, makeWrapper, autoreconfHook,
   bash, fuse, libmspack, openssl, pam, xercesc, icu, libdnet, procps, libtirpc, rpcsvc-proto,
   libX11, libXext, libXinerama, libXi, libXrender, libXrandr, libXtst,
   pkg-config, glib, gdk-pixbuf-xlib, gtk3, gtkmm3, iproute2, dbus, systemd, which,
-  linux-pam, libdrm, udev,
+  libdrm, udev,
   withX ? true }:
 
 stdenv.mkDerivation rec {
