From: "Tomas Drtina" <tm.drtina@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/15] abseil-cpp_202111: drop
Date: Tue, 06 Jun 2023 19:03:43 +0000
Message-ID: <236328.patch.6caf09fba9f7@nixpkgs.nixlore.dev>
In-Reply-To: <236328@nixpkgs.nixlore.dev>
References: <236328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236328/commits/6caf09fba9f7ab1a0cd7b9ac5dd9470c90daba3e
X-GitHub-Login: tm-drtina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 389fc4eaa1e6..39512dea92b3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19784,7 +19784,6 @@ with pkgs;
 
   aalib = callPackage ../development/libraries/aalib { };
 
-  abseil-cpp_202111 = callPackage ../development/libraries/abseil-cpp/202111.nix { };
   abseil-cpp_202103 = callPackage ../development/libraries/abseil-cpp/202103.nix { };
   abseil-cpp_202206 = callPackage ../development/libraries/abseil-cpp/202206.nix { };
   abseil-cpp_202301 = callPackage ../development/libraries/abseil-cpp/202301.nix { };
