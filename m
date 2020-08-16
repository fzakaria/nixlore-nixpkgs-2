From: "Michael Weiss" <dev.primeos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] weston: 8.0.92 -> 8.0.93
Date: Sun, 16 Aug 2020 19:51:55 +0000
Message-ID: <95617.patch.4f3a6a1a59c2@nixpkgs.nixlore.dev>
In-Reply-To: <95617@nixpkgs.nixlore.dev>
References: <95617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95617/commits/4f3a6a1a59c270b9f5e95bcef44cd3d2e4596287
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/weston/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/window-managers/weston/default.nix b/pkgs/applications/window-managers/weston/default.nix
index f26b39188f82..f2cb08ee025c 100644
--- a/pkgs/applications/window-managers/weston/default.nix
+++ b/pkgs/applications/window-managers/weston/default.nix
@@ -10,11 +10,11 @@
 with stdenv.lib;
 stdenv.mkDerivation rec {
   pname = "weston";
-  version = "8.0.92";
+  version = "8.0.93";
 
   src = fetchurl {
     url = "https://wayland.freedesktop.org/releases/${pname}-${version}.tar.xz";
-    sha256 = "0780bzpi2xfcmzkghnalrkczlcmd2ncjvn0k8f0bml7p9z07dpy9";
+    sha256 = "17b70mg02d9ds1nxs8qrm5zks64rsy82bq203bhdv8s9gjwhqxjj";
   };
 
   nativeBuildInputs = [ meson ninja pkg-config wayland ];
