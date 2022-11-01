From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] aspino: remove patchShebangs
Date: Tue, 01 Nov 2022 02:45:31 +0000
Message-ID: <198871.patch.c00ddaf144e8@nixpkgs.nixlore.dev>
In-Reply-To: <198871@nixpkgs.nixlore.dev>
References: <198871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198871/commits/c00ddaf144e85a3d1202437b19960f800fa3aeb7
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/logic/aspino/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/science/logic/aspino/default.nix b/pkgs/applications/science/logic/aspino/default.nix
index 13ee15bc781d..6b0e75de8066 100644
--- a/pkgs/applications/science/logic/aspino/default.nix
+++ b/pkgs/applications/science/logic/aspino/default.nix
@@ -27,7 +27,6 @@ stdenv.mkDerivation {
       --replace "defined(__linux__)" "defined(__linux__) && defined(__x86_64__)"
     substituteInPlace src/MaxSatSolver.cc \
       --replace "occ[i][sign(softLiterals[j])] > 0" "occ[i][sign(softLiterals[j])] != 0"
-    patchShebangs .
   '';
 
   preBuild = ''
