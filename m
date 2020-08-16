From: "Michael Weiss" <dev.primeos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] weston: 8.0.93 -> 9.0.0
Date: Sun, 16 Aug 2020 19:51:56 +0000
Message-ID: <95617.patch.52eb30ec3d10@nixpkgs.nixlore.dev>
In-Reply-To: <95617@nixpkgs.nixlore.dev>
References: <95617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95617/commits/52eb30ec3d101e0e84674085827db18d62f070b1
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Announcement: https://lists.freedesktop.org/archives/wayland-devel/2020-September/041595.html
---
 pkgs/applications/window-managers/weston/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/window-managers/weston/default.nix b/pkgs/applications/window-managers/weston/default.nix
index f2cb08ee025c..a1f3b3708a42 100644
--- a/pkgs/applications/window-managers/weston/default.nix
+++ b/pkgs/applications/window-managers/weston/default.nix
@@ -10,11 +10,11 @@
 with stdenv.lib;
 stdenv.mkDerivation rec {
   pname = "weston";
-  version = "8.0.93";
+  version = "9.0.0";
 
   src = fetchurl {
     url = "https://wayland.freedesktop.org/releases/${pname}-${version}.tar.xz";
-    sha256 = "17b70mg02d9ds1nxs8qrm5zks64rsy82bq203bhdv8s9gjwhqxjj";
+    sha256 = "1zlql0xgiqc3pvgbpnnvj4xvpd91pwva8qf83xfb23if377ddxaw";
   };
 
   nativeBuildInputs = [ meson ninja pkg-config wayland ];
