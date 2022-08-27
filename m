From: =?utf-8?q?Lio=E6=9D=8E=E6=AD=90?= <lionello@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] geth: remove lionello from maintainers
Date: Sat, 27 Aug 2022 20:08:39 +0000
Message-ID: <188533.patch.ea372796ac6d@nixpkgs.nixlore.dev>
In-Reply-To: <188533@nixpkgs.nixlore.dev>
References: <188533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188533/commits/ea372796ac6dbd087ae5048d772e3fb67a451018
X-GitHub-Login: lionello
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/blockchains/go-ethereum/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/blockchains/go-ethereum/default.nix b/pkgs/applications/blockchains/go-ethereum/default.nix
index 7766158193d5..423f1f43b141 100644
--- a/pkgs/applications/blockchains/go-ethereum/default.nix
+++ b/pkgs/applications/blockchains/go-ethereum/default.nix
@@ -56,6 +56,6 @@ in buildGoModule rec {
     homepage = "https://geth.ethereum.org/";
     description = "Official golang implementation of the Ethereum protocol";
     license = with licenses; [ lgpl3Plus gpl3Plus ];
-    maintainers = with maintainers; [ adisbladis lionello RaghavSood ];
+    maintainers = with maintainers; [ adisbladis RaghavSood ];
   };
 }
