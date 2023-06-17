From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xfce.tumbler: enable EPUB thumbnailer support
Date: Sat, 17 Jun 2023 13:04:09 +0000
Message-ID: <238258.patch.d08d66c21604@nixpkgs.nixlore.dev>
In-Reply-To: <238258@nixpkgs.nixlore.dev>
References: <238258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238258/commits/d08d66c21604a315d5d96fff7d75bad1c5384275
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Introduced in https://gitlab.xfce.org/xfce/tumbler/-/merge_requests/6
---
 pkgs/desktops/xfce/core/tumbler/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/desktops/xfce/core/tumbler/default.nix b/pkgs/desktops/xfce/core/tumbler/default.nix
index 609c8f17d6ee..7427e8d74182 100644
--- a/pkgs/desktops/xfce/core/tumbler/default.nix
+++ b/pkgs/desktops/xfce/core/tumbler/default.nix
@@ -4,6 +4,7 @@
 , gdk-pixbuf
 , glib
 , freetype
+, libgepub
 , libgsf
 , poppler
 , gst_all_1
@@ -26,6 +27,7 @@ mkXfceDerivation {
     gdk-pixbuf
     glib
     gst_all_1.gst-plugins-base
+    libgepub # optional EPUB thumbnailer support
     libgsf
     poppler # technically the glib binding
   ];
