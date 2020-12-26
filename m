From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] restore vtkWithQt5
Date: Sat, 26 Dec 2020 10:38:10 +0000
Message-ID: <107617.patch.1ccf615b2dbc@nixpkgs.nixlore.dev>
In-Reply-To: <107617@nixpkgs.nixlore.dev>
References: <107617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107617/commits/1ccf615b2dbc4ee56287394c7d8269847f9905fa
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 28d81485c1e4..0e5e99aa1593 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16436,6 +16436,7 @@ in
   };
 
   vtk = vtk_8;
+  vtkWithQt5 = vtk.override { enableQt = true; };
 
   vulkan-extension-layer = callPackage ../tools/graphics/vulkan-extension-layer { };
   vulkan-headers = callPackage ../development/libraries/vulkan-headers { };
