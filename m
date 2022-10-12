From: "Evangelos Paterakis" <evan@geopjr.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/21] feat: 1.7.0
Date: Wed, 12 Oct 2022 01:09:06 +0000
Message-ID: <195606.patch.f29f0d07982c@nixpkgs.nixlore.dev>
In-Reply-To: <195606@nixpkgs.nixlore.dev>
References: <195606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195606/commits/f29f0d07982c8ec766adef7106b69c5af42882f8
X-GitHub-Login: GeopJr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/crystal/default.nix | 8 ++++----
 pkgs/top-level/all-packages.nix                | 2 +-
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
index e642e8ee7bc5..24832bdaa106 100644
--- a/pkgs/development/compilers/crystal/default.nix
+++ b/pkgs/development/compilers/crystal/default.nix
@@ -268,11 +268,11 @@ rec {
     extraBuildInputs = [ libatomic_ops ];
   };
 
-  crystal_1_6 = generic {
-    version = "1.6.2";
-    sha256 = "sha256-WgU6Y8ww1IYyB0vd5tXwmWBEL5RiPjHA7YzPd21jlsY=";
+  crystal_1_7 = generic {
+    version = "1.7.0";
+    sha256 = "sha256-no6b6PGmc/dhicMLVZIHwi/HOKCVTiWHZ5I+ImBjoQc=";
     binary = binaryCrystal_1_2;
   };
 
-  crystal = crystal_1_6;
+  crystal = crystal_1_7;
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3b22223300cf..7d4bc26d16d5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13892,7 +13892,7 @@ with pkgs;
     llvmPackages = llvmPackages_13;
   })
     crystal_1_2
-    crystal_1_6
+    crystal_1_7
     crystal;
 
   crystal2nix = callPackage ../development/compilers/crystal2nix { };
