From: "Spencer Fishman" <sfishman@anduril.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Remove unused 'fetchpatch' from inputs
Date: Mon, 07 Jun 2021 19:15:34 +0000
Message-ID: <126114.patch.06bf1843e0ad@nixpkgs.nixlore.dev>
In-Reply-To: <126114@nixpkgs.nixlore.dev>
References: <126114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126114/commits/06bf1843e0adea166fcf889847d33c2066ff09d6
X-GitHub-Login: asfishman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/science/math/openblas/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/science/math/openblas/default.nix b/pkgs/development/libraries/science/math/openblas/default.nix
index 3c76ec9d799b..3ffd999fe924 100644
--- a/pkgs/development/libraries/science/math/openblas/default.nix
+++ b/pkgs/development/libraries/science/math/openblas/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, fetchpatch, perl, which
+{ lib, stdenv, fetchFromGitHub, perl, which
 # Most packages depending on openblas expect integer width to match
 # pointer width, but some expect to use 32-bit integers always
 # (for compatibility with reference BLAS).
