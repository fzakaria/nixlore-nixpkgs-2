From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 085/100] appimageTools: don't depend on libav
Date: Fri, 19 Feb 2021 14:09:47 +0000
Message-ID: <113686.patch.865e319f61f7@nixpkgs.nixlore.dev>
In-Reply-To: <113686@nixpkgs.nixlore.dev>
References: <113686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113686/commits/865e319f61f73f84701d38d4096ea56bf5b9e0da
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not in https://github.com/AppImage/pkg2appimage/blob/master/excludelist

(cherry picked from commit d2144f14060f3cf2aa51636876a48d893f85d341)
---
 pkgs/build-support/appimage/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/build-support/appimage/default.nix b/pkgs/build-support/appimage/default.nix
index e6014e35aef9..d28d4b360bed 100644
--- a/pkgs/build-support/appimage/default.nix
+++ b/pkgs/build-support/appimage/default.nix
@@ -120,7 +120,6 @@ rec {
       libusb1
       udev
       dbus-glib
-      libav
       atk
       at-spi2-atk
       libudev0-shim
