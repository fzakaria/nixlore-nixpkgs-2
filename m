From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dpdk: make myself maintainer
Date: Mon, 28 Jun 2021 14:27:51 +0000
Message-ID: <128509.patch.568ca86168da@nixpkgs.nixlore.dev>
In-Reply-To: <128509@nixpkgs.nixlore.dev>
References: <128509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128509/commits/568ca86168da1cb778c4a1adec2f3f781f87d037
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/dpdk/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/dpdk/default.nix b/pkgs/os-specific/linux/dpdk/default.nix
index 32aa4b41f30b..a4bad12b7165 100644
--- a/pkgs/os-specific/linux/dpdk/default.nix
+++ b/pkgs/os-specific/linux/dpdk/default.nix
@@ -72,6 +72,6 @@ in stdenv.mkDerivation rec {
     homepage = "http://dpdk.org/";
     license = with licenses; [ lgpl21 gpl2 bsd2 ];
     platforms =  platforms.linux;
-    maintainers = with maintainers; [ magenbluten orivej ];
+    maintainers = with maintainers; [ magenbluten orivej mic92 ];
   };
 }
