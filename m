From: "Martin Schwaighofer" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fix comment about future removal of patch
Date: Sat, 20 Mar 2021 02:19:51 +0000
Message-ID: <117004.patch.022622046b30@nixpkgs.nixlore.dev>
In-Reply-To: <117004@nixpkgs.nixlore.dev>
References: <117004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117004/commits/022622046b30f90a2b6049c31f3a88f5939f0665
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/science/math/openblas/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/science/math/openblas/default.nix b/pkgs/development/libraries/science/math/openblas/default.nix
index 14ab200bb1d1..cbe2eb3245a5 100644
--- a/pkgs/development/libraries/science/math/openblas/default.nix
+++ b/pkgs/development/libraries/science/math/openblas/default.nix
@@ -117,7 +117,7 @@ stdenv.mkDerivation rec {
   };
 
   # apply https://github.com/xianyi/OpenBLAS/pull/3060 to fix a crash on arm
-  # remove this when updating from 0.3.14
+  # remove this when updating to 0.3.14 or newer
   patches = [
     (fetchpatch {
       name = "label-get_cpu_ftr-as-volatile.patch";
