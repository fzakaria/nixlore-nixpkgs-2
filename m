From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/libraries/libunwind/default.nix
Date: Sun, 27 Mar 2022 21:22:33 +0000
Message-ID: <166006.patch.3be379461154@nixpkgs.nixlore.dev>
In-Reply-To: <166006@nixpkgs.nixlore.dev>
References: <166006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166006/commits/3be3794611543eb4c6216173a8cecdb42fd08df1
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libunwind/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libunwind/default.nix b/pkgs/development/libraries/libunwind/default.nix
index 5184bb7edc9e..bda9001f913f 100644
--- a/pkgs/development/libraries/libunwind/default.nix
+++ b/pkgs/development/libraries/libunwind/default.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
     # Fix for aarch64 and non-4K pages. Remove once upgraded past 1.6.2.
     (fetchpatch {
       url = "https://github.com/libunwind/libunwind/commit/e85b65cec757ef589f28957d0c6c21c498a03bdf.patch";
-      sha256 = "sha256-z2Hpg98D4UMmrE/LC596RFcyxRTvDjD4k7llDPfz1NI=";
+      sha256 = "1lnlygvhqrdrjgw303pg2k2k4ms4gaghpjsgmhk47q83vy1yjwfg";
     })
   ];
 
