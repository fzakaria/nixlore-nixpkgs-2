From: "Suwon Park" <sepiabrown@naver.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] chrome-remote-desktop: alsaLib changed to alsa-lib
Date: Thu, 03 Feb 2022 09:11:54 +0000
Message-ID: <157962.patch.97198da17c3a@nixpkgs.nixlore.dev>
In-Reply-To: <157962@nixpkgs.nixlore.dev>
References: <157962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157962/commits/97198da17c3a6d2e1c6520c823dd3c34e27a48b7
X-GitHub-Login: sepiabrown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/remote/chrome-remote-desktop/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/remote/chrome-remote-desktop/default.nix b/pkgs/applications/networking/remote/chrome-remote-desktop/default.nix
index ab96e159114c..a100fb22e735 100644
--- a/pkgs/applications/networking/remote/chrome-remote-desktop/default.nix
+++ b/pkgs/applications/networking/remote/chrome-remote-desktop/default.nix
@@ -1,5 +1,5 @@
 { enableNewSession ? false, stdenv, pkgs, lib, config, fetchurl, fetchgit, dpkg, python3, glibc, glib, pam, nss
-, nspr, expat, gtk3, dconf, xorg, fontconfig, dbus, alsaLib, shadow, mesa, libdrm, libxkbcommon, wayland }:
+, nspr, expat, gtk3, dconf, xorg, fontconfig, dbus, alsa-lib, shadow, mesa, libdrm, libxkbcommon, wayland }:
 stdenv.mkDerivation rec {
   pname = "chrome-remote-desktop";
   version = "unstable-2022-02-03";
@@ -79,7 +79,7 @@ stdenv.mkDerivation rec {
       xorg.libXScrnSaver
       fontconfig
       dbus.daemon.lib
-      alsaLib
+      alsa-lib
       shadow
       mesa
       libdrm
