From: "Irgendeinwer" <irgendeinwer@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] syncyomi: 1.1.8 -> 1.9.1
Date: Sun, 13 Dec 2026 14:43:58 +0000
Message-ID: <601881.patch.a085ab9aeb8a@nixpkgs.nixlore.dev>
In-Reply-To: <601881@nixpkgs.nixlore.dev>
References: <601881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601881/commits/a085ab9aeb8a072a4fb6de6f1364d25fa1eafc85
X-GitHub-Login: Irgendeinwer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213144358.ueQLr8e5B-AhHJ_0ul5Sto7X6ilV_WC30u9AqIviLlY@z>

Diff: https://github.com/SyncYomi/SyncYomi/compare/v1.1.8...v1.9.1

Changelog: https://github.com/SyncYomi/SyncYomi/releases/tag/v1.9.1
---
 pkgs/by-name/sy/syncyomi/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/sy/syncyomi/package.nix b/pkgs/by-name/sy/syncyomi/package.nix
index 90d3c9d92612..745f57a5e586 100644
--- a/pkgs/by-name/sy/syncyomi/package.nix
+++ b/pkgs/by-name/sy/syncyomi/package.nix
@@ -6,7 +6,7 @@
   libredirect,
   buildGoModule,
   nodejs,
-  pnpm_10,
+  pnpm_11,
   fetchPnpmDeps,
   pnpmConfigHook,
   esbuild,
@@ -28,16 +28,16 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "syncyomi";
-  version = "1.1.8";
+  version = "1.9.1";
 
   src = fetchFromGitHub {
     owner = "SyncYomi";
     repo = "SyncYomi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Dk6s5NXa9NY33/d4F9GDB5T1nKu8/OSEOY5cpIXz7ZA=";
+    hash = "sha256-O0C420esuCqA9cLIEOtD/5YMIi34eWTTVtyfB7HxRxE=";
   };
 
-  vendorHash = "sha256-7AySGQBQHaTp2M1uj5581ZqcpzgexI1KvanWMOc6rx0=";
+  vendorHash = "sha256-fk7/fx4C2WC2QQtOxtEs6o7E9z1ADshY9fB8rwG2DR8=";
 
   subPackages = [ "." ];
 
@@ -75,15 +75,15 @@ buildGoModule (finalAttrs: {
           src
           sourceRoot
           ;
-        pnpm = pnpm_10;
-        fetcherVersion = 4;
-        hash = "sha256-i4ji/NjK6/hpqrma+DJ2x5kKq/YEN3Cy8mKQLy1M+dU=";
+        pnpm = pnpm_11;
+        fetcherVersion = 5;
+        hash = "sha256-872qV5y3kz9RQo3xKkYLnryNNZ3T2Mrw44YuXnI1GIw=";
       };
 
       nativeBuildInputs = [
         nodejs
         pnpmConfigHook
-        pnpm_10
+        pnpm_11
       ];
 
       env.ESBUILD_BINARY_PATH = lib.getExe lockedEsbuild;
