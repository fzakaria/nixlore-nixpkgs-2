From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tomlplusplus: 3.2.0 -> 3.3.0
Date: Wed, 22 Feb 2023 19:54:02 +0000
Message-ID: <217732.patch.2cea31ea63be@nixpkgs.nixlore.dev>
In-Reply-To: <217732@nixpkgs.nixlore.dev>
References: <217732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217732/commits/2cea31ea63be8f8d74f828d6a8cab283738bf8e3
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/development/libraries/tomlplusplus/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/tomlplusplus/default.nix b/pkgs/development/libraries/tomlplusplus/default.nix
index be1c4b7d9c81..a865f88f707d 100644
--- a/pkgs/development/libraries/tomlplusplus/default.nix
+++ b/pkgs/development/libraries/tomlplusplus/default.nix
@@ -1,22 +1,23 @@
 { lib
 , stdenv
 , meson
+, cmake
 , ninja
 , fetchFromGitHub
 }:
 
 stdenv.mkDerivation rec {
   pname = "tomlplusplus";
-  version = "3.2.0";
+  version = "3.3.0";
 
   src = fetchFromGitHub {
     owner = "marzer";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-nohO4eySs73BSgjvq+uzybiE5lw2rFY5YqGbl/oqGek=";
+    hash = "sha256-INX8TOEumz4B5coSxhiV7opc3rYJuQXT2k1BJ3Aje1M=";
   };
 
-  nativeBuildInputs = [ meson ninja ];
+  nativeBuildInputs = [ meson cmake ninja ];
 
   meta = with lib;{
     homepage = "https://github.com/marzer/tomlplusplus";
