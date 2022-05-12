From: "Ivan Kozik" <ivan@ludios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/64] qrupdate: fix grammar in comment
Date: Thu, 12 May 2022 06:17:40 +0000
Message-ID: <172663.patch.f2d76348f797@nixpkgs.nixlore.dev>
In-Reply-To: <172663@nixpkgs.nixlore.dev>
References: <172663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172663/commits/f2d76348f797a903ccda68c7b5781e52f377c1af
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qrupdate/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/qrupdate/default.nix b/pkgs/development/libraries/qrupdate/default.nix
index 17d7d7070120..f0face88377f 100644
--- a/pkgs/development/libraries/qrupdate/default.nix
+++ b/pkgs/development/libraries/qrupdate/default.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
   preBuild =
     # Check that blas and lapack are compatible
     assert (blas.isILP64 == lapack.isILP64);
-  # We don't have structuredAttrs yet implemented, and we need to use space
+  # We don't yet have structuredAttrs implemented, and we need to use space-
   # separated values in makeFlags, so only this works.
   ''
     makeFlagsArray+=(
