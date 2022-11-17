From: "Rehno Lindeque" <rehno.lindeque@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vulkan-utils: remove empty package
Date: Thu, 17 Nov 2022 14:32:44 +0000
Message-ID: <201635.patch.9a89d0dea010@nixpkgs.nixlore.dev>
In-Reply-To: <201635@nixpkgs.nixlore.dev>
References: <201635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201635/commits/9a89d0dea0108fd9dd609e0b0bdd25fcfc2e912f
X-GitHub-Login: rehno-lindeque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a79cfe743cda..232fc9563863 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22920,7 +22920,6 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) AppKit Cocoa;
   };
   vulkan-tools-lunarg = callPackage ../tools/graphics/vulkan-tools-lunarg { };
-  vulkan-utils = haskell.lib.compose.justStaticExecutables haskellPackages.vulkan-utils;
   vulkan-validation-layers = callPackage ../development/tools/vulkan-validation-layers { };
 
   vxl = callPackage ../development/libraries/vxl { };
