From: "Suwon Park" <sepiabrown@naver.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] chrome-remote-desktop: dbus_daemon alias changed to dbus.daemon
Date: Thu, 03 Feb 2022 09:11:53 +0000
Message-ID: <157962.patch.f453bd2c9ad6@nixpkgs.nixlore.dev>
In-Reply-To: <157962@nixpkgs.nixlore.dev>
References: <157962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157962/commits/f453bd2c9ad68f5e6719d78301bae56a22823a73
X-GitHub-Login: sepiabrown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/remote/chrome-remote-desktop/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/remote/chrome-remote-desktop/default.nix b/pkgs/applications/networking/remote/chrome-remote-desktop/default.nix
index 0e60fc37e1ba..ab96e159114c 100644
--- a/pkgs/applications/networking/remote/chrome-remote-desktop/default.nix
+++ b/pkgs/applications/networking/remote/chrome-remote-desktop/default.nix
@@ -1,5 +1,5 @@
 { enableNewSession ? false, stdenv, pkgs, lib, config, fetchurl, fetchgit, dpkg, python3, glibc, glib, pam, nss
-, nspr, expat, gtk3, dconf, xorg, fontconfig, dbus_daemon, alsaLib, shadow, mesa, libdrm, libxkbcommon, wayland }:
+, nspr, expat, gtk3, dconf, xorg, fontconfig, dbus, alsaLib, shadow, mesa, libdrm, libxkbcommon, wayland }:
 stdenv.mkDerivation rec {
   pname = "chrome-remote-desktop";
   version = "unstable-2022-02-03";
@@ -78,7 +78,7 @@ stdenv.mkDerivation rec {
       xorg.libxcb
       xorg.libXScrnSaver
       fontconfig
-      dbus_daemon.lib
+      dbus.daemon.lib
       alsaLib
       shadow
       mesa
