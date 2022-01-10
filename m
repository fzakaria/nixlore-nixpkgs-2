From: "Alexandre Mazari" <scaroo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] strawberry: add gstreamer-bad dependency
Date: Mon, 10 Jan 2022 19:56:35 +0000
Message-ID: <154322.patch.3f035275c516@nixpkgs.nixlore.dev>
In-Reply-To: <154322@nixpkgs.nixlore.dev>
References: <154322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154322/commits/3f035275c516b8129e27e504d4b242e6bfe82561
X-GitHub-Login: amazari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add gstreamer-bad dependency to expand the set of supported formats when using the gstreamer backend (ex, AIFF).
---
 pkgs/applications/audio/strawberry/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/audio/strawberry/default.nix b/pkgs/applications/audio/strawberry/default.nix
index fd75a4a8e5d7..7e9d4bef17cb 100644
--- a/pkgs/applications/audio/strawberry/default.nix
+++ b/pkgs/applications/audio/strawberry/default.nix
@@ -72,6 +72,7 @@ mkDerivation rec {
     gstreamer
     gst-plugins-base
     gst-plugins-good
+    gst-plugins-bad
     gst-plugins-ugly
   ]) ++ lib.optional withVlc libvlc;
 
