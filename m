From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/tools/audio/acousticbrainz-client/default.nix
Date: Wed, 10 Mar 2021 14:50:11 +0000
Message-ID: <115780.patch.2f99b3e0f65f@nixpkgs.nixlore.dev>
In-Reply-To: <115780@nixpkgs.nixlore.dev>
References: <115780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115780/commits/2f99b3e0f65fdf4978492da5b666ee9f8809acdc
X-GitHub-Login: eduardosm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/acousticbrainz-client/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/audio/acousticbrainz-client/default.nix b/pkgs/tools/audio/acousticbrainz-client/default.nix
index a5347dcfb320..a08710fe1219 100644
--- a/pkgs/tools/audio/acousticbrainz-client/default.nix
+++ b/pkgs/tools/audio/acousticbrainz-client/default.nix
@@ -21,7 +21,7 @@ python3Packages.buildPythonApplication rec {
 
   postInstall = ''
     # The installer includes a copy of the streaming_extractor_music binary (not a symlink),
-    # which we don't need, because the wrapper adds ${essentia-extractor}/binary to PATH.
+    # which we don't need, because the wrapper adds essentia-extractor/binary to PATH.
     rm $out/bin/streaming_extractor_music
   '';
 
