From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildNpmPackage: add lilyinstarlight as maintainer/code owner
Date: Tue, 27 Jun 2023 19:01:44 +0000
Message-ID: <240178.patch.c9abff9027bc@nixpkgs.nixlore.dev>
In-Reply-To: <240178@nixpkgs.nixlore.dev>
References: <240178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240178/commits/c9abff9027bc673e71dec5ff9c083fbf004b0b38
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is long overdue, Lily has done more than me for Node.js in Nixpkgs
by this point.
---
 .github/CODEOWNERS                                 | 6 +++---
 pkgs/build-support/node/fetch-npm-deps/default.nix | 2 +-
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
index 2aec0fbc6759..01a7ddf81419 100644
--- a/.github/CODEOWNERS
+++ b/.github/CODEOWNERS
@@ -293,9 +293,9 @@ pkgs/development/python-modules/buildcatrust/ @ajs124 @lukegb @mweinelt
 /pkgs/development/compilers/dotnet  @IvarWithoutBones
 
 # Node.js
-/pkgs/build-support/node/build-npm-package      @winterqt
-/pkgs/build-support/node/fetch-npm-deps         @winterqt
-/doc/languages-frameworks/javascript.section.md @winterqt
+/pkgs/build-support/node/build-npm-package      @lilyinstarlight @winterqt
+/pkgs/build-support/node/fetch-npm-deps         @lilyinstarlight @winterqt
+/doc/languages-frameworks/javascript.section.md @lilyinstarlight @winterqt
 
 # OCaml
 /pkgs/build-support/ocaml           @ulrikstrid
diff --git a/pkgs/build-support/node/fetch-npm-deps/default.nix b/pkgs/build-support/node/fetch-npm-deps/default.nix
index 41cad9d12ee6..3d9928a5d19e 100644
--- a/pkgs/build-support/node/fetch-npm-deps/default.nix
+++ b/pkgs/build-support/node/fetch-npm-deps/default.nix
@@ -115,7 +115,7 @@
 
     meta = with lib; {
       description = "Prefetch dependencies from npm (for use with `fetchNpmDeps`)";
-      maintainers = with maintainers; [ winter ];
+      maintainers = with maintainers; [ lilyinstarlight winter ];
       license = licenses.mit;
     };
   };
