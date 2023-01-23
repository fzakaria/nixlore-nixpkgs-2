From: "Bouke van der Bijl" <i@bou.ke>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] openmvs: add missing gmp, mpfr
Date: Mon, 23 Jan 2023 10:35:00 +0000
Message-ID: <212242.patch.8003109e3933@nixpkgs.nixlore.dev>
In-Reply-To: <212242@nixpkgs.nixlore.dev>
References: <212242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212242/commits/8003109e393300dcfc40272ad4eb4aa177b68a25
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/misc/openmvs/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/science/misc/openmvs/default.nix b/pkgs/applications/science/misc/openmvs/default.nix
index c019e26abbf5..4e3f5a81881b 100644
--- a/pkgs/applications/science/misc/openmvs/default.nix
+++ b/pkgs/applications/science/misc/openmvs/default.nix
@@ -7,9 +7,11 @@
 , eigen
 , fetchFromGitHub
 , glfw
+, gmp
 , libjpeg
 , libpng
 , libtiff
+, mpfr
 , opencv
 , openmp
 , pkg-config
@@ -47,9 +49,11 @@ stdenv.mkDerivation rec {
     cgal
     eigen
     glfw
+    gmp
     libjpeg
     libpng
     libtiff
+    mpfr
     opencv
     openmp
     vcg
