From: "magnouvean" <c6af1d08-d039-472f-b890-6eaf2e96e961@anonaddy.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] g4music: add gst-plugins-bad for m4a support
Date: Fri, 18 Aug 2023 17:05:09 +0000
Message-ID: <249992.patch.c9dc4c1e1568@nixpkgs.nixlore.dev>
In-Reply-To: <249992@nixpkgs.nixlore.dev>
References: <249992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249992/commits/c9dc4c1e1568ae6413b33d1a7e0551f968c286cd
X-GitHub-Login: magnouvean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/g4music/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/audio/g4music/default.nix b/pkgs/applications/audio/g4music/default.nix
index 3e45bf4d8752..6cefefcb1d29 100644
--- a/pkgs/applications/audio/g4music/default.nix
+++ b/pkgs/applications/audio/g4music/default.nix
@@ -38,6 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     gtk4
     libadwaita
   ] ++ (with gst_all_1; [
+    gst-plugins-bad
     gst-plugins-base
     gst-plugins-good
     gstreamer
