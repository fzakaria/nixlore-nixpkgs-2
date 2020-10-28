From: "Christoph Stich" <cstich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] Update pkgs/development/compilers/julia/1.5.nix
Date: Wed, 28 Oct 2020 13:45:48 +0000
Message-ID: <101933.patch.69a54effe7e3@nixpkgs.nixlore.dev>
In-Reply-To: <101933@nixpkgs.nixlore.dev>
References: <101933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101933/commits/69a54effe7e3717a2a9d2db5cf38604d3fdb3ad8
X-GitHub-Login: cstich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/compilers/julia/1.5.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/julia/1.5.nix b/pkgs/development/compilers/julia/1.5.nix
index 3ddac7f2b334..22b28aeb6e77 100644
--- a/pkgs/development/compilers/julia/1.5.nix
+++ b/pkgs/development/compilers/julia/1.5.nix
@@ -66,9 +66,7 @@ stdenv.mkDerivation rec {
     arpack fftw fftwSinglePrec gmp libgit2 libunwind mpfr
     pcre2.dev blas lapack openlibm openspecfun readline utf8proc
     zlib
-  ]
-  ++ stdenv.lib.optionals stdenv.isDarwin [CoreServices ApplicationServices]
-  ;
+  ] ++ stdenv.lib.optionals stdenv.isDarwin [CoreServices ApplicationServices];
 
   nativeBuildInputs = [ curl gfortran m4 makeWrapper patchelf perl python2 which ];
 
