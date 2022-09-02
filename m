From: "rian" <19516527+360ied@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] classicube: remove comments in imports
Date: Fri, 02 Sep 2022 17:17:45 +0000
Message-ID: <189491.patch.39419fe9fe26@nixpkgs.nixlore.dev>
In-Reply-To: <189491@nixpkgs.nixlore.dev>
References: <189491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189491/commits/39419fe9fe26cf1e5cf3f9f3ed43fb6822f2d0ad
X-GitHub-Login: 360ied
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/games/classicube/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/games/classicube/default.nix b/pkgs/games/classicube/default.nix
index 5254a5b25d17..8a7af01baa8c 100644
--- a/pkgs/games/classicube/default.nix
+++ b/pkgs/games/classicube/default.nix
@@ -1,15 +1,12 @@
 { lib
 , stdenv
 , fetchFromGitHub
-  # native build dependencies
 , dos2unix
 , makeWrapper
-  # build dependencies
 , SDL2
 , libGL
 , curl
 , openal
-  # runtime dependencies
 , liberation_ttf
 }:
 
