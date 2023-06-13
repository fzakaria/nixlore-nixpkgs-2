From: "Jack Kelly" <jack@jackkelly.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mirrors: Remove `roy`
Date: Tue, 13 Jun 2023 12:02:59 +0000
Message-ID: <237552.patch.6c0f4e3b1061@nixpkgs.nixlore.dev>
In-Reply-To: <237552@nixpkgs.nixlore.dev>
References: <237552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237552/commits/6c0f4e3b106109cb395d4f89dcca22eff9f0daf0
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Roy Marples now releases his code via GitHub.
---
 pkgs/build-support/fetchurl/mirrors.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/build-support/fetchurl/mirrors.nix b/pkgs/build-support/fetchurl/mirrors.nix
index 2f12be0a897d..2546b8e6dc99 100644
--- a/pkgs/build-support/fetchurl/mirrors.nix
+++ b/pkgs/build-support/fetchurl/mirrors.nix
@@ -175,12 +175,6 @@
     "https://download.qt.io/"
   ];
 
-  # Roy marples mirrors
-  roy = [
-    "https://roy.marples.name/downloads/"
-    "https://cflags.cc/roy/"
-  ];
-
   # Sage mirrors (https://www.sagemath.org/mirrors.html)
   sageupstream = [
     # Africa (HTTPS)
