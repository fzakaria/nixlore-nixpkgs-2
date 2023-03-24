From: "Jeremy Kolb" <kjeremy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] remove unused fetchpatch
Date: Fri, 24 Mar 2023 16:15:54 +0000
Message-ID: <222909.patch.742a1ff5b291@nixpkgs.nixlore.dev>
In-Reply-To: <222909@nixpkgs.nixlore.dev>
References: <222909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222909/commits/742a1ff5b291cf47bebdaaebd20664561e9d66a9
X-GitHub-Login: tksldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8daaf8e398f356513147fec989e6222ea842fd8b)
---
 pkgs/applications/virtualization/open-vm-tools/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/open-vm-tools/default.nix b/pkgs/applications/virtualization/open-vm-tools/default.nix
index 0188093a77dd..79dad692e988 100644
--- a/pkgs/applications/virtualization/open-vm-tools/default.nix
+++ b/pkgs/applications/virtualization/open-vm-tools/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchFromGitHub, fetchpatch, makeWrapper, autoreconfHook
+{ stdenv, lib, fetchFromGitHub, makeWrapper, autoreconfHook
 , bash, fuse3, libmspack, openssl, pam, xercesc, icu, libdnet, procps, libtirpc, rpcsvc-proto
 , libX11, libXext, libXinerama, libXi, libXrender, libXrandr, libXtst
 , pkg-config, glib, gdk-pixbuf-xlib, gtk3, gtkmm3, iproute2, dbus, systemd, which
