From: "Lord-Valen" <lord_valen@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] atomic-swap: add lord-valen to maintainers
Date: Tue, 04 Jul 2023 23:46:48 +0000
Message-ID: <241574.patch.c4bef725fb99@nixpkgs.nixlore.dev>
In-Reply-To: <241574@nixpkgs.nixlore.dev>
References: <241574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241574/commits/c4bef725fb99d6841d8adc05b0faefabfa25e9a3
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/blockchains/atomic-swap/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/blockchains/atomic-swap/default.nix b/pkgs/applications/blockchains/atomic-swap/default.nix
index 6084a488d30f..496a67fa546e 100644
--- a/pkgs/applications/blockchains/atomic-swap/default.nix
+++ b/pkgs/applications/blockchains/atomic-swap/default.nix
@@ -36,6 +36,6 @@ buildGoModule {
     homepage = "https://github.com/AthanorLabs/atomic-swap";
     description = "ETH-XMR atomic swap implementation";
     license = with licenses; [ lgpl3Only ];
-    maintainers = with maintainers; [ happysalada ];
+    maintainers = with maintainers; [ happysalada lord-valen ];
   };
 }
