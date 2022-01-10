From: "Alexandre Mazari" <alexandre.mazari@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] strawberry: Add gstreamer-bad dependency
Date: Mon, 10 Jan 2022 20:01:01 +0000
Message-ID: <154323.patch.1d4d7d199d19@nixpkgs.nixlore.dev>
In-Reply-To: <154323@nixpkgs.nixlore.dev>
References: <154323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154323/commits/1d4d7d199d198e47caf1bed65122cf2a8b982549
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
 
