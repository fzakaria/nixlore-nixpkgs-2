From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] binance: switch to electron_13
Date: Sat, 04 Dec 2021 17:03:43 +0000
Message-ID: <148609.patch.dbe84e2bc4ee@nixpkgs.nixlore.dev>
In-Reply-To: <148609@nixpkgs.nixlore.dev>
References: <148609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148609/commits/dbe84e2bc4ee886cb77e9c4357d9d69c5f498d74
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

electron-14 resulted in blank screen on start

(cherry picked from commit df22f8eeae0ae77b41ad5e6f54c3b8a136f4eaf5)
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 276ee9209813..d8a7af8be239 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1476,7 +1476,7 @@ with pkgs;
   bic = callPackage ../development/interpreters/bic { };
 
   binance = callPackage ../applications/misc/binance {
-    electron = electron_12;
+    electron = electron_13;
   };
 
   bit = callPackage ../applications/version-management/git-and-tools/bit { };
