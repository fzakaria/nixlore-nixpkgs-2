From: "boogewooge" <56923667+boogewooge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] clementine: add gst-plugins-bad to buildInputs
Date: Thu, 12 May 2022 11:19:43 +0000
Message-ID: <172689.patch.392742146f84@nixpkgs.nixlore.dev>
In-Reply-To: <172689@nixpkgs.nixlore.dev>
References: <172689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172689/commits/392742146f847352f76a35df4b14f5669a234d11
X-GitHub-Login: boogewooge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

clementine: add gst-plugins-bad to buildInputs

`gst-plugins-bad` is required to play internet radio streams in clementine.

Specifically, this fixes the `No URI handler implemented for "http"` error when trying to play internet radio streams in clementine.
---
 pkgs/applications/audio/clementine/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/clementine/default.nix b/pkgs/applications/audio/clementine/default.nix
index a7f58e0d68bb..10eabc5e32fc 100644
--- a/pkgs/applications/audio/clementine/default.nix
+++ b/pkgs/applications/audio/clementine/default.nix
@@ -84,7 +84,7 @@ let
     gettext
     glew
     gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-bad
+    gst_all_1.gst-plugins-bad 
     gst_all_1.gstreamer
     gvfs
     libechonest
