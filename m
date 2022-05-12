From: "Ivan Kozik" <ivan@ludios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/64] treewide: fix misspellings of "separated"
Date: Thu, 12 May 2022 06:17:39 +0000
Message-ID: <172663.patch.211fcc6f06ca@nixpkgs.nixlore.dev>
In-Reply-To: <172663@nixpkgs.nixlore.dev>
References: <172663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172663/commits/211fcc6f06ca9db870f37b5bdb0d6a12fd478ab1
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qrupdate/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/qrupdate/default.nix b/pkgs/development/libraries/qrupdate/default.nix
index d3d821ba1db1..17d7d7070120 100644
--- a/pkgs/development/libraries/qrupdate/default.nix
+++ b/pkgs/development/libraries/qrupdate/default.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
     # Check that blas and lapack are compatible
     assert (blas.isILP64 == lapack.isILP64);
   # We don't have structuredAttrs yet implemented, and we need to use space
-  # seprated values in makeFlags, so only this works.
+  # separated values in makeFlags, so only this works.
   ''
     makeFlagsArray+=(
       "LAPACK=-L${lapack}/lib -llapack"
