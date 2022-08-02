From: "Mostly Void" <7rat13@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] fix formatting error
Date: Tue, 02 Aug 2022 11:42:51 +0000
Message-ID: <184801.patch.905182010a5e@nixpkgs.nixlore.dev>
In-Reply-To: <184801@nixpkgs.nixlore.dev>
References: <184801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184801/commits/905182010a5ec1b1863ee11515ea3256de052071
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 73cbb70502a3..532774d81f79 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11689,7 +11689,7 @@ with pkgs;
     nodejs = nodejs_latest;
   };
 
-  wasmedge = callPackage ../development/tools/wasmedge { 
+  wasmedge = callPackage ../development/tools/wasmedge {
     llvmPackages = llvmPackages_12;
   };
 
