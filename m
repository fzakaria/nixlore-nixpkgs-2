From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] saga: use proj 6
Date: Mon, 14 Sep 2020 20:53:51 +0000
Message-ID: <98002.patch.03e5179067b6@nixpkgs.nixlore.dev>
In-Reply-To: <98002@nixpkgs.nixlore.dev>
References: <98002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98002/commits/03e5179067b668e864064e7c9d9adef94b9ebfd2
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/gis/saga/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/gis/saga/default.nix b/pkgs/applications/gis/saga/default.nix
index 716972342edf..aa418148209e 100644
--- a/pkgs/applications/gis/saga/default.nix
+++ b/pkgs/applications/gis/saga/default.nix
@@ -6,7 +6,7 @@
 # not native
 , gdal
 , wxGTK31-gtk3
-, proj_5
+, proj
 , dxflib
 , curl
 , libiodbc
@@ -56,7 +56,7 @@ stdenv.mkDerivation rec {
     hdf5
     gdal
     wxGTK31-gtk3
-    proj_5
+    proj
     libharu
     opencv
     vigra
