From: "Henry-Hiles" <henry@henryhiles.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] dart: 3.14.1 -> 3.14.3
Date: Tue, 08 Dec 2026 16:35:05 +0000
Message-ID: <599480.patch.a03f9b7793d5@nixpkgs.nixlore.dev>
In-Reply-To: <599480@nixpkgs.nixlore.dev>
References: <599480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599480/commits/a03f9b7793d56bb05a4db79dc546913fa4e9c53a
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/dart/source/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/dart/source/default.nix b/pkgs/development/compilers/dart/source/default.nix
index d5381d48abc7..33194c3dc16f 100644
--- a/pkgs/development/compilers/dart/source/default.nix
+++ b/pkgs/development/compilers/dart/source/default.nix
@@ -23,7 +23,7 @@
 }:
 
 let
-  version = "3.14.1";
+  version = "3.14.3";
 
   tools = callPackage ../../flutter/engine/tools.nix { inherit (stdenv) hostPlatform buildPlatform; };
 
@@ -76,7 +76,7 @@ let
 
     outputHashAlgo = "sha256";
     outputHashMode = "recursive";
-    outputHash = "sha256-uLZKzNnpNdPDOf//c5Wa3rqqs6N/BILhR7qByDqFBaA=";
+    outputHash = "sha256-63wZxKpWLKqwtle+zOr/T/y3FfODWIWjA6aCCabH/Nw=";
 
     buildCommand = ''
       mkdir source
