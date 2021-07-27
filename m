From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] gpsd: remove ? null
Date: Tue, 27 Jul 2021 12:42:36 +0000
Message-ID: <131681.patch.fa0f9b76a3ea@nixpkgs.nixlore.dev>
In-Reply-To: <131681@nixpkgs.nixlore.dev>
References: <131681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131681/commits/fa0f9b76a3ea7828d7a71ba7e78ea087308f619e
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/gpsd/default.nix | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/servers/gpsd/default.nix b/pkgs/servers/gpsd/default.nix
index d6f7fbea3ded..e7746fa34f0a 100644
--- a/pkgs/servers/gpsd/default.nix
+++ b/pkgs/servers/gpsd/default.nix
@@ -15,17 +15,17 @@
 
 # optional deps for GUI packages
 , guiSupport ? true
-, dbus-glib ? null
-, libX11 ? null
-, libXt ? null
-, libXpm ? null
-, libXaw ? null
-, libXext ? null
-, gobject-introspection ? null
-, pango ? null
-, gdk-pixbuf ? null
-, atk ? null
-, wrapGAppsHook ? null
+, dbus-glib
+, libX11
+, libXt
+, libXpm
+, libXaw
+, libXext
+, gobject-introspection
+, pango
+, gdk-pixbuf
+, atk
+, wrapGAppsHook
 
 , gpsdUser ? "gpsd", gpsdGroup ? "dialout"
 }:
