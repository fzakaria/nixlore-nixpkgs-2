From: "Philipp Bartsch" <phil@grmr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] cozy: add gst-plugin-bad
Date: Sun, 29 Aug 2021 12:06:03 +0000
Message-ID: <136097.patch.a3c6a337686c@nixpkgs.nixlore.dev>
In-Reply-To: <136097@nixpkgs.nixlore.dev>
References: <136097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136097/commits/a3c6a337686cea58eab5d52625b5935c917c809e
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds support for: ISO Media, Apple iTunes ALAC/AAC-LC (.M4A) Audio
---
 pkgs/applications/audio/cozy-audiobooks/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/audio/cozy-audiobooks/default.nix b/pkgs/applications/audio/cozy-audiobooks/default.nix
index 3a53f7d2df92..fa864700dbe7 100644
--- a/pkgs/applications/audio/cozy-audiobooks/default.nix
+++ b/pkgs/applications/audio/cozy-audiobooks/default.nix
@@ -58,6 +58,7 @@ python3Packages.buildPythonApplication rec {
     gst-plugins-good
     gst-plugins-ugly
     gst-plugins-base
+    gst-plugins-bad
   ]);
 
   propagatedBuildInputs = with python3Packages; [
