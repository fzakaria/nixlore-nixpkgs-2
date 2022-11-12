From: "Erich Spaker" <erichspaker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] swiProlog: 8.3.29 -> 8.4.3
Date: Sat, 12 Nov 2022 18:13:55 +0000
Message-ID: <200913.patch.b991fb3461a7@nixpkgs.nixlore.dev>
In-Reply-To: <200913@nixpkgs.nixlore.dev>
References: <200913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200913/commits/b991fb3461a73f546af7d32638b48b4471cbd1e0
X-GitHub-Login: blueforesticarus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/swi-prolog/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/swi-prolog/default.nix b/pkgs/development/compilers/swi-prolog/default.nix
index a1eb060d6bab..3692e60997f6 100644
--- a/pkgs/development/compilers/swi-prolog/default.nix
+++ b/pkgs/development/compilers/swi-prolog/default.nix
@@ -34,7 +34,7 @@
 }:
 
 let
-  version = "8.3.29";
+  version = "8.4.3";
   packInstall = swiplPath: pack:
     ''${swiplPath}/bin/swipl -g "pack_install(${pack}, [package_directory(\"${swiplPath}/lib/swipl/pack\"), silent(true), interactive(false)])." -t "halt."
     '';
@@ -45,9 +45,9 @@ stdenv.mkDerivation {
 
   src = fetchFromGitHub {
     owner = "SWI-Prolog";
-    repo = "swipl-devel";
+    repo = "swipl";
     rev = "V${version}";
-    sha256 = "sha256-2QYY3VDG3dhbv5gtSid4eMYMxhhpggCedJL+RhtbbaU=";
+    sha256 = "sha256-cbR+6WYxvzF37XIufEKs+TQNNgrsYaCkZskQy8zWrIY=";
     fetchSubmodules = true;
   };
 
