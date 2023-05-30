From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blueberry: add missing libnotify
Date: Tue, 30 May 2023 05:23:30 +0000
Message-ID: <234935.patch.990e429f0693@nixpkgs.nixlore.dev>
In-Reply-To: <234935@nixpkgs.nixlore.dev>
References: <234935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234935/commits/990e429f0693329d3deb7fb482ecb5e9bbbc780e
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ref: https://github.com/NixOS/nixpkgs/issues/234833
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
