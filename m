From: "Scott Zhu Reeves" <327943+star-szr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ddev: 1.22.2 -> 1.22.3
Date: Fri, 22 Sep 2023 14:51:46 +0000
Message-ID: <256708.patch.4c87c30d00b8@nixpkgs.nixlore.dev>
In-Reply-To: <256708@nixpkgs.nixlore.dev>
References: <256708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256708/commits/4c87c30d00b82b75547ad9e4f90768ab4ec5c8ea
X-GitHub-Login: star-szr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/ddev/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/virtualization/ddev/default.nix b/pkgs/applications/virtualization/ddev/default.nix
index dab4033486eb..0b4412432ab0 100644
--- a/pkgs/applications/virtualization/ddev/default.nix
+++ b/pkgs/applications/virtualization/ddev/default.nix
@@ -2,13 +2,13 @@
 
 buildGoModule rec {
   pname = "ddev";
-  version = "1.22.2";
+  version = "1.22.3";
 
   src = fetchFromGitHub {
     owner = "ddev";
     repo = "ddev";
     rev = "v${version}";
-    hash = "sha256-S3NesYJH66vqMSDSd2UKWyjOjrZYasY0sWqYMiQC7i0=";
+    hash = "sha256-KxBnnNs7dmNGZR048FSDoCZ7+P1IXnhH6iy7e0y+2f8=";
   };
 
   vendorHash = null;
