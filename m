From: "Mika Tammi" <mika.tammi@unikie.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firecracker: Fix invalid hash for aarch64-linux package
Date: Sun, 09 Apr 2023 14:36:44 +0000
Message-ID: <225433.patch.faf13d4aa667@nixpkgs.nixlore.dev>
In-Reply-To: <225433@nixpkgs.nixlore.dev>
References: <225433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225433/commits/faf13d4aa667f2f22e33bdaed98077bec52b1cc6
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Mika Tammi <mika.tammi@unikie.com>
---
 pkgs/applications/virtualization/firecracker/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/firecracker/default.nix b/pkgs/applications/virtualization/firecracker/default.nix
index 66932260886d..591e2f4bb559 100644
--- a/pkgs/applications/virtualization/firecracker/default.nix
+++ b/pkgs/applications/virtualization/firecracker/default.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation {
   sourceRoot = ".";
   src = dlbin {
     x86_64-linux = "sha256-RkFlc+atTB9zHRAjQSqe4nJ9N7I9FE/RBeEcXoCk0T8=";
-    aarch64-linux = "sha256-AqVFqUbMtjPmOsSgAaJ2AFNc0McC708fAD36qLz0VAc=";
+    aarch64-linux = "sha256-EVI4AI1wKkJbN/H+8kYi5Xvf1+J1Cp7B1W56Kt6cOAo=";
   };
 
   dontConfigure = true;
