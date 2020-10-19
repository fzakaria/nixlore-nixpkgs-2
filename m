From: "Evan Stoll" <evanjsx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Remove trailing whitespace
Date: Mon, 19 Oct 2020 03:27:30 +0000
Message-ID: <101048.patch.80d34ab9a482@nixpkgs.nixlore.dev>
In-Reply-To: <101048@nixpkgs.nixlore.dev>
References: <101048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101048/commits/80d34ab9a4822c2ede2642274ce2af5cc25d2897
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/imgbrd-grabber/default.nix | 4 ++--
 pkgs/top-level/all-packages.nix                       | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/graphics/imgbrd-grabber/default.nix b/pkgs/applications/graphics/imgbrd-grabber/default.nix
index 259f40567072..883279511162 100644
--- a/pkgs/applications/graphics/imgbrd-grabber/default.nix
+++ b/pkgs/applications/graphics/imgbrd-grabber/default.nix
@@ -70,10 +70,10 @@ stdenv.mkDerivation rec {
   '';
 
   postInstall = ''
-    # move the binaries to the share/Grabber folder so 
+    # move the binaries to the share/Grabber folder so
     # some relative links can be resolved (e.g. settings.ini)
     mv $out/bin/* $out/share/Grabber/
-    
+
     cd ../..
     # run the package.sh with $out/share/Grabber as the $APP_DIR 
     sh ./scripts/package.sh $out/share/Grabber
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fbac860828b8..54fd9d260d87 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21429,7 +21429,7 @@ in
 
   img2pdf = with python3Packages; toPythonApplication img2pdf;
 
-  imgbrd-grabber = qt5.callPackage ../applications/graphics/imgbrd-grabber/default.nix { 
+  imgbrd-grabber = qt5.callPackage ../applications/graphics/imgbrd-grabber/default.nix {
     typescript = nodePackages.typescript;
   };
 
