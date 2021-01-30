From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] Update pkgs/stdenv/generic/default.nix
Date: Sat, 30 Jan 2021 10:25:29 +0000
Message-ID: <111284.patch.227693ed69a0@nixpkgs.nixlore.dev>
In-Reply-To: <111284@nixpkgs.nixlore.dev>
References: <111284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111284/commits/227693ed69a03605d7b9d5e051f2158aaf8cbe3c
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: John Ericson <git@JohnEricson.me>
---
 pkgs/stdenv/generic/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
index 125eff9aec57..52d57a6decee 100644
--- a/pkgs/stdenv/generic/default.nix
+++ b/pkgs/stdenv/generic/default.nix
@@ -153,11 +153,11 @@ let
       }) mkDerivation;
 
       # Slated for deprecation in 21.11
-      lib = builtins.trace ( "Warning: `stdenv.lib` is deprecated "
-                           + "and will be removed in the next release. "
-                           + "Please use `pkgs.lib` instead. "
-                           + "For more information see https://github.com/NixOS/nixpkgs/issues/108938")
-                           lib;
+      lib = builtins.trace
+        ( "Warning: `stdenv.lib` is deprecated and will be removed in the next release."
+         + " Please use `pkgs.lib` instead."
+         + " For more information see https://github.com/NixOS/nixpkgs/issues/108938")
+        lib;
 
       inherit fetchurlBoot;
 
