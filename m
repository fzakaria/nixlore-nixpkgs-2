From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] all-packages.nix: a small reorganization
Date: Sat, 14 Nov 2020 03:38:33 +0000
Message-ID: <103768.patch.fb1c3a2e1d9a@nixpkgs.nixlore.dev>
In-Reply-To: <103768@nixpkgs.nixlore.dev>
References: <103768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103768/commits/fb1c3a2e1d9af4419af34651e8e0a300b4e69479
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now the science/geometry expressions are in a same block of the all-packages
file.
---
 pkgs/top-level/all-packages.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b30e42e100d8..017ac9c7a13e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1163,10 +1163,6 @@ in
 
   gaia = callPackage ../development/libraries/gaia { };
 
-  antiprism = callPackage ../applications/science/geometry/antiprism { };
-
-  gama = callPackage ../applications/science/geometry/gama { };
-
   gamecube-tools = callPackage ../development/tools/gamecube-tools { };
 
   gammy = qt5.callPackage ../tools/misc/gammy { };
@@ -26163,6 +26159,10 @@ julia_15 = callPackage ../development/compilers/julia/1.5.nix {
 
   ### SCIENCE/GEOMETRY
 
+  antiprism = callPackage ../applications/science/geometry/antiprism { };
+
+  gama = callPackage ../applications/science/geometry/gama { };
+
   drgeo = callPackage ../applications/science/geometry/drgeo {
     inherit (gnome2) libglade;
     guile = guile_1_8;
