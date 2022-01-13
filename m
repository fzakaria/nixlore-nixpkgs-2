From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/21] fixup! ligo: 0.27.0 -> 0.34.0
Date: Thu, 13 Jan 2022 15:45:35 +0000
Message-ID: <154901.patch.c4f647e57542@nixpkgs.nixlore.dev>
In-Reply-To: <154901@nixpkgs.nixlore.dev>
References: <154901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154901/commits/c4f647e5754266b100605200f6f07f61652cc8b0
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ligo/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/compilers/ligo/default.nix b/pkgs/development/compilers/ligo/default.nix
index e6f2ca5147cb..33a0ad49bd3d 100644
--- a/pkgs/development/compilers/ligo/default.nix
+++ b/pkgs/development/compilers/ligo/default.nix
@@ -45,7 +45,6 @@ coq.ocamlPackages.buildDunePackage rec {
     cmdliner
     core
     ocaml-recovery-parser
-    menhirSdk
   ];
 
   checkInputs = [
