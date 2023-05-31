From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blueberry: add missing libnotify
Date: Wed, 31 May 2023 06:01:23 +0000
Message-ID: <235134.patch.f83d0ac0dd43@nixpkgs.nixlore.dev>
In-Reply-To: <235134@nixpkgs.nixlore.dev>
References: <235134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235134/commits/f83d0ac0dd4325447e1baaa28418bf9f939d84b1
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ref: https://github.com/NixOS/nixpkgs/issues/234833
(cherry picked from commit 990e429f0693329d3deb7fb482ecb5e9bbbc780e)
---
 pkgs/tools/bluetooth/blueberry/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/bluetooth/blueberry/default.nix b/pkgs/tools/bluetooth/blueberry/default.nix
index a9c45f27abcd..ac64242fe646 100644
--- a/pkgs/tools/bluetooth/blueberry/default.nix
+++ b/pkgs/tools/bluetooth/blueberry/default.nix
@@ -6,6 +6,7 @@
 , gnome
 , gobject-introspection
 , intltool
+, libnotify
 , pavucontrol
 , python3Packages
 , util-linux
@@ -33,6 +34,7 @@ stdenv.mkDerivation rec {
     bluez-tools
     cinnamon.xapp
     gnome.gnome-bluetooth_1_0
+    libnotify
     python3Packages.python
     util-linux
   ];
