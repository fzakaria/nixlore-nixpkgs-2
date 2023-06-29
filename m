From: "Nathan Ringo" <nathan@remexre.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.sedlex: 3.1 -> 3.2
Date: Thu, 29 Jun 2023 20:08:54 +0000
Message-ID: <240597.patch.c6bbe4e80c3c@nixpkgs.nixlore.dev>
In-Reply-To: <240597@nixpkgs.nixlore.dev>
References: <240597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240597/commits/c6bbe4e80c3c91424187fda5b3e376666cf3dd2b
X-GitHub-Login: remexre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ocaml-community/sedlex/releases/tag/v3.2
---
 pkgs/development/ocaml-modules/sedlex/default.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/ocaml-modules/sedlex/default.nix b/pkgs/development/ocaml-modules/sedlex/default.nix
index 0ce962417ed7..aaa5a275db7a 100644
--- a/pkgs/development/ocaml-modules/sedlex/default.nix
+++ b/pkgs/development/ocaml-modules/sedlex/default.nix
@@ -11,12 +11,9 @@
 
 let param =
   if lib.versionAtLeast ppxlib.version "0.26.0" then
-    if lib.versionAtLeast ocaml.version "4.14" then {
-      version = "3.1";
-      sha256 = "sha256-qG8Wxd/ATwoogeKJDyt5gkGhP5Wvc0j0mMqcoVDkeq4=";
-    } else {
-      version = "3.0";
-      sha256 = "sha256-+4ggynMznVfjviMBjXil8CXdMByq4kSmDz6P2PyEETA=";
+    {
+      version = "3.2";
+      sha256 = "sha256-5Vf1LRhSotNpTPzHmRgCMRYtrpgaspLlyzv1XdGt+u8=";
     }
   else {
     version = "2.5";
