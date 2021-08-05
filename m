From: "Matthias C. M. Troffaes" <matthias.troffaes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] wolfssl: remove myself from maintainers
Date: Thu, 05 Aug 2021 08:55:08 +0000
Message-ID: <132752.patch.de5a1390bdb9@nixpkgs.nixlore.dev>
In-Reply-To: <132752@nixpkgs.nixlore.dev>
References: <132752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132752/commits/de5a1390bdb9b6e4fb1d385dcfade28f52225634
X-GitHub-Login: VergeDX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/wolfssl/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/wolfssl/default.nix b/pkgs/development/libraries/wolfssl/default.nix
index f4bfa96a6ffc..d696961a4eb0 100644
--- a/pkgs/development/libraries/wolfssl/default.nix
+++ b/pkgs/development/libraries/wolfssl/default.nix
@@ -48,6 +48,6 @@ stdenv.mkDerivation rec {
     homepage = "https://www.wolfssl.com/";
     platforms = platforms.all;
     license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ fab mcmtroffaes ];
+    maintainers = with maintainers; [ fab ];
   };
 }
