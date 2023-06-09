From: =?utf-8?q?Felix_Schr=C3=B6ter?= <dev@felschr.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] filebot: 5.0.2 -> 5.0.3
Date: Fri, 09 Jun 2023 06:16:50 +0000
Message-ID: <236790.patch.c0e036d5aab3@nixpkgs.nixlore.dev>
In-Reply-To: <236790@nixpkgs.nixlore.dev>
References: <236790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236790/commits/c0e036d5aab3e2927930d7100c8a787eeb2108ed
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 450d3f71238b8bd717442f99510a8a85508b3019)
---
 pkgs/applications/video/filebot/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/filebot/default.nix b/pkgs/applications/video/filebot/default.nix
index 09f99f400aa6..0c0d07d1eaf7 100644
--- a/pkgs/applications/video/filebot/default.nix
+++ b/pkgs/applications/video/filebot/default.nix
@@ -9,11 +9,11 @@ let
   };
 in stdenv.mkDerivation rec {
   pname = "filebot";
-  version = "5.0.2";
+  version = "5.0.3";
 
   src = fetchurl {
     url = "https://web.archive.org/web/20230418205553/https://get.filebot.net/filebot/FileBot_${version}/FileBot_${version}-portable.tar.xz";
-    hash = "sha256-XnzBXZy/gNA8qf7XairoviRmdQiXHbW19BgbHL52SP0=";
+    hash = "sha256-8FTmR+ztR2ugPcgHvfwyh9yfxPiUJdeAVvjjl5cQCy0=";
   };
 
   unpackPhase = "tar xvf $src";
