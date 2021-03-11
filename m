From: "Max Hille" <mh@lambdasoup.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] brave: add pipewire client library
Date: Thu, 11 Mar 2021 15:55:43 +0000
Message-ID: <115959.patch.55c053317fb6@nixpkgs.nixlore.dev>
In-Reply-To: <115959@nixpkgs.nixlore.dev>
References: <115959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115959/commits/55c053317fb694d8255c4c4d366ed204ec9144df
X-GitHub-Login: maxhille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/brave/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/browsers/brave/default.nix b/pkgs/applications/networking/browsers/brave/default.nix
index 1138c1e292ec..e4a6ec2acf8a 100644
--- a/pkgs/applications/networking/browsers/brave/default.nix
+++ b/pkgs/applications/networking/browsers/brave/default.nix
@@ -36,6 +36,7 @@
 , nspr
 , nss
 , pango
+, pipewire
 , udev
 , xorg
 , zlib
@@ -80,6 +81,7 @@ rpath = lib.makeLibraryPath [
   nspr
   nss
   pango
+  pipewire
   udev
   xdg-utils
   xorg.libxcb
