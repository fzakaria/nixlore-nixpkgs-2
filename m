From: "Tomas Drtina" <tdrtina-ext@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/15] tensorflow-lite: unpin abseil-cpp
Date: Tue, 06 Jun 2023 19:03:34 +0000
Message-ID: <236328.patch.4042a3b2478c@nixpkgs.nixlore.dev>
In-Reply-To: <236328@nixpkgs.nixlore.dev>
References: <236328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236328/commits/4042a3b2478c6a89f7566c4d9915e9e020b28102
X-GitHub-Login: tm-drtina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 383853213da8..60c9e3986560 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4040,9 +4040,7 @@ with pkgs;
     cudaSupport = config.cudaSupport or false;
   };
 
-  tensorflow-lite = callPackage ../development/libraries/science/math/tensorflow-lite {
-    abseil-cpp = abseil-cpp_202103;
-  };
+  tensorflow-lite = callPackage ../development/libraries/science/math/tensorflow-lite { };
 
   tiny-cuda-nn = callPackage ../development/libraries/science/math/tiny-cuda-nn { };
 
