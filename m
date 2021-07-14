From: "Carsten Burstedde" <burstedde@ins.uni-bonn.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] White space
Date: Wed, 14 Jul 2021 08:13:24 +0000
Message-ID: <130156.patch.b9839993d617@nixpkgs.nixlore.dev>
In-Reply-To: <130156@nixpkgs.nixlore.dev>
References: <130156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130156/commits/b9839993d617837c0b2eb616914bd75e207e33cc
X-GitHub-Login: cburstedde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/science/math/p4est-sc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/science/math/p4est-sc/default.nix b/pkgs/development/libraries/science/math/p4est-sc/default.nix
index 62919c8a4a5b..eeb1d14b910a 100644
--- a/pkgs/development/libraries/science/math/p4est-sc/default.nix
+++ b/pkgs/development/libraries/science/math/p4est-sc/default.nix
@@ -24,8 +24,8 @@ stdenv.mkDerivation {
 
   strictDeps = true;
   nativeBuildInputs = [ autoreconfHook pkg-config ];
-  propagatedNativeBuildInputs =
-    lib.optional mpiSupport mpi ++ lib.optional isOpenmpi openssh
+  propagatedNativeBuildInputs = lib.optional mpiSupport mpi
+    ++ lib.optional isOpenmpi openssh
   ;
   propagatedBuildInputs = [ zlib ];
   inherit debugEnable mpiSupport;
