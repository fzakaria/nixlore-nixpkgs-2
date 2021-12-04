From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] geogebra6: switch to electron_14
Date: Sat, 04 Dec 2021 17:03:39 +0000
Message-ID: <148609.patch.d28bbe114fd9@nixpkgs.nixlore.dev>
In-Reply-To: <148609@nixpkgs.nixlore.dev>
References: <148609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148609/commits/d28bbe114fd91c450f95bd960dae3f0343fbb95d
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

arch uses electron_14 for their package
electron_12 is eol

(cherry picked from commit 3c35508df52b49b234d4e31c58d5573bba27cfb7)
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c82622a2e533..54d5e4e23cc0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -31812,7 +31812,7 @@ with pkgs;
 
   geogebra = callPackage ../applications/science/math/geogebra { };
   geogebra6 = callPackage ../applications/science/math/geogebra/geogebra6.nix {
-    electron = electron_12;
+    electron = electron_14;
    };
 
   maxima = callPackage ../applications/science/math/maxima {
