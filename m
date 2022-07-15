From: "Daniel Olsen" <daniel.olsen99@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] hydrus: unpin python version
Date: Fri, 15 Jul 2022 16:48:25 +0000
Message-ID: <181615.patch.0c06b48a3949@nixpkgs.nixlore.dev>
In-Reply-To: <181615@nixpkgs.nixlore.dev>
References: <181615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181615/commits/0c06b48a3949f7cd897f8a56e4d9555cc4ffd651
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 76562ec8d93f2373c024de917f0ba50b4cabeec2)
---
 pkgs/top-level/all-packages.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5437460e0f3e..5601a8fb9844 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26785,8 +26785,7 @@ with pkgs;
 
   gtk-pipe-viewer = perlPackages.callPackage ../applications/video/pipe-viewer { withGtk3 = true; };
 
-  hydrus = python39Packages.callPackage ../applications/graphics/hydrus {
-    python3Packages = python39Packages;
+  hydrus = python3Packages.callPackage ../applications/graphics/hydrus {
     inherit miniupnpc_2 swftools;
     inherit (qt5) wrapQtAppsHook;
   };
