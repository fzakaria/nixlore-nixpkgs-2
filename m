From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] libreswan: add rnhmjoj as maintainer
Date: Sun, 16 May 2021 15:32:20 +0000
Message-ID: <123254.patch.90d6e6fe0f53@nixpkgs.nixlore.dev>
In-Reply-To: <123254@nixpkgs.nixlore.dev>
References: <123254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123254/commits/90d6e6fe0f53821c72a559a31608f700d07da7f5
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/libreswan/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/libreswan/default.nix b/pkgs/tools/networking/libreswan/default.nix
index 4a69bc1e9934..4132da1966d2 100644
--- a/pkgs/tools/networking/libreswan/default.nix
+++ b/pkgs/tools/networking/libreswan/default.nix
@@ -132,6 +132,6 @@ stdenv.mkDerivation rec {
     description = "A free software implementation of the VPN protocol based on IPSec and the Internet Key Exchange";
     platforms = platforms.linux ++ platforms.freebsd;
     license = with licenses; [ gpl2Plus mpl20 ] ;
-    maintainers = [ maintainers.afranchuk ];
+    maintainers = with maintainers; [ afranchuk rnhmjoj ];
   };
 }
