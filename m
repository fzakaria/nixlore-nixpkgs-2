From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.camlimages_4_1: fix meta
Date: Thu, 22 Apr 2021 14:24:01 +0000
Message-ID: <120217.patch.4224e8927df4@nixpkgs.nixlore.dev>
In-Reply-To: <120217@nixpkgs.nixlore.dev>
References: <120217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120217/commits/4224e8927df43def6f3f0725868d2a80c1284d84
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should have changed meta.branch in 70e33e3ae34 ("glsurf: use current giflib"),
but I overlooked it.

The bitbucket URL doesn't seem to exist any more, so I've updated the
homepage to the GitLab repository we fetch the sources from.

Fixes: 70e33e3ae34 ("glsurf: use current giflib")
---
 pkgs/development/ocaml-modules/camlimages/4.1.2.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/camlimages/4.1.2.nix b/pkgs/development/ocaml-modules/camlimages/4.1.2.nix
index 437cb84d15d3..dba303afdf24 100644
--- a/pkgs/development/ocaml-modules/camlimages/4.1.2.nix
+++ b/pkgs/development/ocaml-modules/camlimages/4.1.2.nix
@@ -28,8 +28,8 @@ stdenv.mkDerivation rec {
   '';
 
   meta = with lib; {
-    branch = "4.0";
-    homepage = "https://bitbucket.org/camlspotter/camlimages";
+    branch = "4.1";
+    homepage = "https://gitlab.com/camlspotter/camlimages";
     description = "OCaml image processing library";
     license = licenses.lgpl2;
     maintainers = [ maintainers.vbgl ];
