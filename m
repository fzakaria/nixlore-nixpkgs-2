From: "Robert Hensing" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixUnstable: use commit url for patch
Date: Thu, 28 Jan 2021 10:49:58 +0000
Message-ID: <111005.patch.f56fa9538dd2@nixpkgs.nixlore.dev>
In-Reply-To: <111005@nixpkgs.nixlore.dev>
References: <111005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111005/commits/f56fa9538dd2c460a779016593e9e634c3392018
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jörg Thalheim <Mic92@users.noreply.github.com>
---
 pkgs/tools/package-management/nix/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index fdeed0acfe64..9ab08007ec71 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -229,7 +229,7 @@ in rec {
       # Fix the ETag bug. PR merged. Remove when updating to >= 20210125
       # https://github.com/NixOS/nixpkgs/pull/109309#issuecomment-768331750
       (fetchpatch {
-        url = "https://patch-diff.githubusercontent.com/raw/NixOS/nix/pull/4470.diff";
+        url = "https://github.com/NixOS/nix/commit/c5b42c5a42138329c6d02da0d8a53cb59c6077f4.patch";
         sha256 = "sha256-d4RNOKMxa4NMbFgYcqWRv2ByHt8F/XUWV+6P9qHz7S4=";
       })
     ];
