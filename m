From: "Andrew Bruce" <me@andrewbruce.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] shuriken: fix description and longDescription
Date: Fri, 17 Feb 2023 18:08:49 +0000
Message-ID: <216837.patch.0a73200ef70e@nixpkgs.nixlore.dev>
In-Reply-To: <216837@nixpkgs.nixlore.dev>
References: <216837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216837/commits/0a73200ef70e5d3d865e61132d3666e044191995
X-GitHub-Login: camelpunch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/shuriken/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/shuriken/default.nix b/pkgs/applications/audio/shuriken/default.nix
index 91bb4ff69a0d..b4ddcab21197 100644
--- a/pkgs/applications/audio/shuriken/default.nix
+++ b/pkgs/applications/audio/shuriken/default.nix
@@ -59,7 +59,15 @@ mkDerivation rec {
 
   meta = with lib;
     {
-      description = "Shuriken is an open source beat slicer which harnesses the power of aubio's onset detection algorithms and Rubber Band's time stretching capabilities. A simple Qt interface makes it easy to slice up drum loops, assign individual drum hits to MIDI keys, and change the tempo of loops in real-time. The JUCE library takes care of handling audio and MIDI behind the scenes.";
+      description = "Shuriken Beat Slicer";
+      longDescription = ''
+        Shuriken is an open source beat slicer which harnesses the power of
+        aubio's onset detection algorithms and Rubber Band's time stretching
+        capabilities. A simple Qt interface makes it easy to slice up drum
+        loops, assign individual drum hits to MIDI keys, and change the tempo
+        of loops in real-time. The JUCE library takes care of handling audio
+        and MIDI behind the scenes.
+      '';
       homepage = "https://github.com/rock-hopper/shuriken";
       license = licenses.gpl2;
       platforms = platforms.linux;
