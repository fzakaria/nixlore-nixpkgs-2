From: "kvtb" <76634406+kvtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix build
Date: Sat, 31 Jul 2021 00:57:00 +0000
Message-ID: <132183.patch.8d08494533bf@nixpkgs.nixlore.dev>
In-Reply-To: <132183@nixpkgs.nixlore.dev>
References: <132183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132183/commits/8d08494533bfde0bf84f08cfc590ad362be20d08
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/chromium/common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index 30b30e5cf78a..2f22c885854f 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -11,7 +11,7 @@
 , nspr, systemd, libkrb5
 , util-linux, alsa-lib
 , bison, gperf
-, glib, gtk3, gtk4 ? null, dbus-glib
+, glib, gtk3, gdk-pixbuf, gtk4 ? null, dbus-glib
 , glibc
 , libXScrnSaver, libXcursor, libXtst, libxshmfence, libGLU, libGL
 , protobuf, speechd, libXdamage, cups
