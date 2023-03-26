From: "Ali Caglayan" <alizter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] add NixOS/ocaml to OCaml CODEOWNERS
Date: Sun, 26 Mar 2023 23:13:02 +0000
Message-ID: <223314.patch.a3920f0fcfe9@nixpkgs.nixlore.dev>
In-Reply-To: <223314@nixpkgs.nixlore.dev>
References: <223314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223314/commits/a3920f0fcfe91e5060fe53f3d75a5632d31a6430
X-GitHub-Login: Alizter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ali Caglayan <alizter@gmail.com>
---
 .github/CODEOWNERS | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
index 63ed536b9644..0581e4193c56 100644
--- a/.github/CODEOWNERS
+++ b/.github/CODEOWNERS
@@ -312,6 +312,7 @@ pkgs/development/python-modules/buildcatrust/ @ajs124 @lukegb @mweinelt
 /doc/languages-frameworks/javascript.section.md @winterqt
 
 # OCaml
-/pkgs/build-support/ocaml           @romildo @superherointj @ulrikstrid
-/pkgs/development/compilers/ocaml   @romildo @superherointj @ulrikstrid
-/pkgs/development/ocaml-modules     @romildo @superherointj @ulrikstrid
+/pkgs/top-level/ocaml-packages.nix  @NixOS/ocaml
+/pkgs/build-support/ocaml           @NixOS/ocaml
+/pkgs/development/compilers/ocaml   @NixOS/ocaml
+/pkgs/development/ocaml-modules     @NixOS/ocaml
