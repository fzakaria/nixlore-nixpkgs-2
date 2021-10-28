From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gromacs: fix formatting
Date: Thu, 28 Oct 2021 14:46:38 +0000
Message-ID: <143396.patch.a3286ac6cb49@nixpkgs.nixlore.dev>
In-Reply-To: <143396@nixpkgs.nixlore.dev>
References: <143396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143396/commits/a3286ac6cb49a84f44f7ba936ea1b3a724f69770
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/molecular-dynamics/gromacs/default.nix     | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/science/molecular-dynamics/gromacs/default.nix b/pkgs/applications/science/molecular-dynamics/gromacs/default.nix
index a78f462e6f1d..f7756f33499e 100644
--- a/pkgs/applications/science/molecular-dynamics/gromacs/default.nix
+++ b/pkgs/applications/science/molecular-dynamics/gromacs/default.nix
@@ -1,8 +1,8 @@
-{ lib, stdenv, fetchurl, cmake, hwloc, fftw, perl, blas, lapack, mpi, cudatoolkit,
-  singlePrec ? true,
-  enableMpi ? false,
-  enableCuda ? false,
-  cpuAcceleration ? null
+{ lib, stdenv, fetchurl, cmake, hwloc, fftw, perl, blas, lapack, mpi, cudatoolkit
+, singlePrec ? true
+, enableMpi ? false
+, enableCuda ? false
+, cpuAcceleration ? null
 }:
 
 let
