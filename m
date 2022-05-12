From: "boogewooge" <56923667+boogewooge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] clementine: add gst-plugins-bad to buildInputs
Date: Thu, 12 May 2022 11:19:44 +0000
Message-ID: <172689.patch.88b80a6f7343@nixpkgs.nixlore.dev>
In-Reply-To: <172689@nixpkgs.nixlore.dev>
References: <172689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172689/commits/88b80a6f734383b3a5a774b569cc88fef3e821ba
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
index 10eabc5e32fc..a7f58e0d68bb 100644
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
