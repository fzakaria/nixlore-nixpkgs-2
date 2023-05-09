From: "Daniel Hancock" <dhancock@camelot.network>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/2]_linux=5Fxanmod=5Flatest:_6.2.12_=E2=86=92_6.3.1?=
Date: Tue, 09 May 2023 11:15:10 +0000
Message-ID: <230860.patch.3935fb4af723@nixpkgs.nixlore.dev>
In-Reply-To: <230860@nixpkgs.nixlore.dev>
References: <230860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230860/commits/3935fb4af723e789c240b1e38823f9d82479563f
X-GitHub-Login: Pheoxy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index 50c28c9e588a..64d01c9f1683 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -9,8 +9,8 @@ let
   };
 
   mainVariant = {
-    version = "6.2.12";
-    hash = "sha256-K/s1nSLOrzZ/A3pnv9qFs8SkI9R6keG0WGV1o7K6jUQ=";
+    version = "6.3.1";
+    hash = "sha256-ofCL8LxSndjj2pg8tphe58n51+TbSDcLDrCFGFSoLhg=";
     variant = "main";
   };
 
