From: "Bernardo Meurer" <bernardo@meurer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] beets: remove usage of ? null
Date: Sun, 08 May 2022 05:33:17 +0000
Message-ID: <172032.patch.6eab16313f83@nixpkgs.nixlore.dev>
In-Reply-To: <172032@nixpkgs.nixlore.dev>
References: <172032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172032/commits/6eab16313f83c13a13fff652622c0e6c5317ea0b
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/beets/builtin-plugins.nix | 16 ++++++++--------
 pkgs/tools/audio/beets/common.nix          | 16 ++++++++--------
 2 files changed, 16 insertions(+), 16 deletions(-)

diff --git a/pkgs/tools/audio/beets/builtin-plugins.nix b/pkgs/tools/audio/beets/builtin-plugins.nix
index 86a29f77188d..1fef39ef72f5 100644
--- a/pkgs/tools/audio/beets/builtin-plugins.nix
+++ b/pkgs/tools/audio/beets/builtin-plugins.nix
@@ -1,13 +1,13 @@
 { stdenv
-, aacgain ? null
-, essentia-extractor ? null
-, ffmpeg ? null
-, flac ? null
-, imagemagick ? null
-, keyfinder-cli ? null
+, aacgain
+, essentia-extractor
+, ffmpeg
+, flac
+, imagemagick
+, keyfinder-cli
 , lib
-, mp3gain ? null
-, mp3val ? null
+, mp3gain
+, mp3val
 , python3Packages
 , ...
 }: {
diff --git a/pkgs/tools/audio/beets/common.nix b/pkgs/tools/audio/beets/common.nix
index 8007a1ffc60e..3c7ad800c3b7 100644
--- a/pkgs/tools/audio/beets/common.nix
+++ b/pkgs/tools/audio/beets/common.nix
@@ -10,14 +10,14 @@
 , writeScript
 
   # plugin deps
-, aacgain ? null
-, essentia-extractor ? null
-, ffmpeg ? null
-, flac ? null
-, imagemagick ? null
-, keyfinder-cli ? null
-, mp3gain ? null
-, mp3val ? null
+, aacgain
+, essentia-extractor
+, ffmpeg
+, flac
+, imagemagick
+, keyfinder-cli
+, mp3gain
+, mp3val
 
 , src
 , version
