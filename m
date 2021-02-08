From: =?utf-8?q?Paul_Lie=CC=81tar?= <paul@lietar.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Fix typo
Date: Mon, 08 Feb 2021 13:59:06 +0000
Message-ID: <112401.patch.56d622f706e9@nixpkgs.nixlore.dev>
In-Reply-To: <112401@nixpkgs.nixlore.dev>
References: <112401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112401/commits/56d622f706e9c09331eadd08914464e779fe057d
X-GitHub-Login: plietar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/misc/newlib/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/misc/newlib/default.nix b/pkgs/development/misc/newlib/default.nix
index 85a8e728cd5f..f9e9d03ea462 100644
--- a/pkgs/development/misc/newlib/default.nix
+++ b/pkgs/development/misc/newlib/default.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation ((if (with stdenv.targetPlatform; isOr1k || isVc4 || isXtens
 }) // {
   src = with stdenv.targetPlatform;
     if isXtensa then xtensa-src
-    else default-src;
+    else normal-src;
   depsBuildBuild = [ buildPackages.stdenv.cc ];
 
   # newlib expects CC to build for build platform, not host platform
