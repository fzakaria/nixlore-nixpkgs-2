From: "Ali Caglayan" <alizter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] undo addition of teams and use names directly
Date: Sun, 26 Mar 2023 23:13:03 +0000
Message-ID: <223314.patch.c2862dbb6820@nixpkgs.nixlore.dev>
In-Reply-To: <223314@nixpkgs.nixlore.dev>
References: <223314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223314/commits/c2862dbb68201983c0c896e36889e660ec6992ec
X-GitHub-Login: Alizter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ali Caglayan <alizter@gmail.com>
---
 .github/CODEOWNERS | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
index 0581e4193c56..0d3694dc541a 100644
--- a/.github/CODEOWNERS
+++ b/.github/CODEOWNERS
@@ -312,7 +312,7 @@ pkgs/development/python-modules/buildcatrust/ @ajs124 @lukegb @mweinelt
 /doc/languages-frameworks/javascript.section.md @winterqt
 
 # OCaml
-/pkgs/top-level/ocaml-packages.nix  @NixOS/ocaml
-/pkgs/build-support/ocaml           @NixOS/ocaml
-/pkgs/development/compilers/ocaml   @NixOS/ocaml
-/pkgs/development/ocaml-modules     @NixOS/ocaml
+/pkgs/top-level/ocaml-packages.nix  @romildo @superherointj @ulrikstrid @Alizter
+/pkgs/build-support/ocaml           @romildo @superherointj @ulrikstrid @Alizter
+/pkgs/development/compilers/ocaml   @romildo @superherointj @ulrikstrid @Alizter
+/pkgs/development/ocaml-modules     @romildo @superherointj @ulrikstrid @Alizter
