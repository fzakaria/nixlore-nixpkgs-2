From: "Alexandre Iooss" <erdnaxe@crans.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kicad.base: add pcre2 on darwin
Date: Thu, 18 May 2023 06:52:45 +0000
Message-ID: <232569.patch.41879fa01727@nixpkgs.nixlore.dev>
In-Reply-To: <232569@nixpkgs.nixlore.dev>
References: <232569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232569/commits/41879fa0172711b568e1740bfe039e86f93eb794
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/electronics/kicad/base.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/electronics/kicad/base.nix b/pkgs/applications/science/electronics/kicad/base.nix
index 1b0bdc3ae49c..5f046469191f 100644
--- a/pkgs/applications/science/electronics/kicad/base.nix
+++ b/pkgs/applications/science/electronics/kicad/base.nix
@@ -121,6 +121,7 @@ stdenv.mkDerivation rec {
     doxygen
     graphviz
     pkg-config
+    pcre2
   ]
   # wanted by configuration on linux, doesn't seem to affect performance
   # no effect on closure size
@@ -135,7 +136,6 @@ stdenv.mkDerivation rec {
     dbus
     at-spi2-core
     libXtst
-    pcre2
   ];
 
   buildInputs = [
