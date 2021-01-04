From: "ppenguin" <hieronymusv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Update default.nix: remove superfluous experiment from freecad recipe
Date: Mon, 04 Jan 2021 21:05:51 +0000
Message-ID: <108424.patch.1a9ae5c8c31c@nixpkgs.nixlore.dev>
In-Reply-To: <108424@nixpkgs.nixlore.dev>
References: <108424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108424/commits/1a9ae5c8c31c8b94225a1609d438735ddc040879
X-GitHub-Login: ppenguin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/freecad/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/applications/graphics/freecad/default.nix b/pkgs/applications/graphics/freecad/default.nix
index 52854bd774b0..97116d8f1112 100644
--- a/pkgs/applications/graphics/freecad/default.nix
+++ b/pkgs/applications/graphics/freecad/default.nix
@@ -26,9 +26,6 @@ in mkDerivation rec {
     wrapQtAppsHook
   ];
 
-  # extra python pkgs for WorkBenches
-  # propagatedBuildInputs = [ yaml ];
-
   buildInputs = [
     cmake coin3d xercesc ode eigen opencascade-occt gts
     zlib swig gfortran soqt libf2c makeWrapper mpi vtk hdf5 medfile
