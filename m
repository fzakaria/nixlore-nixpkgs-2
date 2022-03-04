From: "Julien Pivotto" <roidelapluie@inuits.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go: 1.17.7 -> 1.17.8
Date: Fri, 04 Mar 2022 13:57:42 +0000
Message-ID: <162773.patch.d23b02f543d9@nixpkgs.nixlore.dev>
In-Reply-To: <162773@nixpkgs.nixlore.dev>
References: <162773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162773/commits/d23b02f543d99639523e58d4c7af3fd659609588
X-GitHub-Login: roidelapluie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Julien Pivotto <roidelapluie@inuits.eu>
---
 pkgs/development/compilers/go/1.17.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/go/1.17.nix b/pkgs/development/compilers/go/1.17.nix
index 4b2a3d39a982..4ea4a7e3a63b 100644
--- a/pkgs/development/compilers/go/1.17.nix
+++ b/pkgs/development/compilers/go/1.17.nix
@@ -54,11 +54,11 @@ in
 
 stdenv.mkDerivation rec {
   pname = "go";
-  version = "1.17.7";
+  version = "1.17.8";
 
   src = fetchurl {
     url = "https://dl.google.com/go/go${version}.src.tar.gz";
-    sha256 = "sha256-wQjNM7c7GRGgK2l3Qd896kPgGlxOCOQJ6LOg43RdK00=";
+    sha256 = "sha256-Lv/NiYFA2nmgYfN4TKT42LE9gR+yq+na0kBEQtq733o=";
   };
 
   # perl is used for testing go vet
