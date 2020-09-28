From: "Michael Raskin" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Merge pull request #98988 from 7c6f434c/wpsoffice-ffmpeg
Date: Mon, 28 Sep 2020 05:52:15 +0000
Message-ID: <98989.patch.bd07da314249@nixpkgs.nixlore.dev>
In-Reply-To: <98989@nixpkgs.nixlore.dev>
References: <98989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98989/commits/bd07da3142491bcbb64069be4e6f75570b594e93
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wpsoffice: keep using ffmpeg_3
(cherry picked from commit 064e082296ceea51bf6f14424e5eca1506836a20)
---
 pkgs/applications/office/wpsoffice/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/office/wpsoffice/default.nix b/pkgs/applications/office/wpsoffice/default.nix
index e34c548f6010..cc8412e1ac5f 100644
--- a/pkgs/applications/office/wpsoffice/default.nix
+++ b/pkgs/applications/office/wpsoffice/default.nix
@@ -12,7 +12,7 @@
 , cups
 , dbus
 , expat
-, ffmpeg
+, ffmpeg_3
 , fontconfig
 , freetype
 , gdk-pixbuf
@@ -71,7 +71,7 @@ stdenv.mkDerivation rec {
     cairo
     dbus.lib
     expat
-    ffmpeg
+    ffmpeg_3
     fontconfig
     freetype
     gdk-pixbuf
