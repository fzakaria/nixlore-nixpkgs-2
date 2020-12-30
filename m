From: "Michael Del Casino" <64436441+asm-volatile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Fix trailing whitespace
Date: Wed, 30 Dec 2020 23:48:38 +0000
Message-ID: <108000.patch.fc086af38239@nixpkgs.nixlore.dev>
In-Reply-To: <108000@nixpkgs.nixlore.dev>
References: <108000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108000/commits/fc086af382393e452ec663f3b0095443f6fe484d
X-GitHub-Login: asm-volatile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/cudatoolkit/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/cudatoolkit/default.nix b/pkgs/development/compilers/cudatoolkit/default.nix
index b22d2b286713..b3b7b305fba6 100644
--- a/pkgs/development/compilers/cudatoolkit/default.nix
+++ b/pkgs/development/compilers/cudatoolkit/default.nix
@@ -145,12 +145,11 @@ in rec {
 
     gcc = gcc9;
   };
-  
+
   cudatoolkit_11_1 = common {
     version = "11.1.1";
     url = "https://developer.download.nvidia.com/compute/cuda/11.1.1/local_installers/cuda_11.1.1_455.32.00_linux.run";
     sha256 = "13yxv2fgvdnqqbwh1zb80x4xhyfkbajfkwyfpdg9493010kngbiy";
-    
     gcc = gcc9;
   };
 
