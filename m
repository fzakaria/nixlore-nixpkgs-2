From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vtk: fix egg-info
Date: Wed, 17 May 2023 20:44:19 +0000
Message-ID: <232495.patch.73424fa2eb27@nixpkgs.nixlore.dev>
In-Reply-To: <232495@nixpkgs.nixlore.dev>
References: <232495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232495/commits/73424fa2eb27fe8cabb246fc00d4db8d89e1719b
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/vtk/vtk.egg-info | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/vtk/vtk.egg-info b/pkgs/development/libraries/vtk/vtk.egg-info
index a244450ad767..c932fce54070 100644
--- a/pkgs/development/libraries/vtk/vtk.egg-info
+++ b/pkgs/development/libraries/vtk/vtk.egg-info
@@ -1,4 +1,5 @@
 Metadata-Version: 2.1
+Name: vtk
 Version: @VTK_VER@
 Summary: VTK is an open-source toolkit for 3D computer graphics, image processing, and visualization
 Platform: UNKNOWN
