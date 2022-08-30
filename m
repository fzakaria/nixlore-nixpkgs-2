From: "Ian Macalinao" <ian@moving.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] update license
Date: Tue, 30 Aug 2022 15:56:20 +0000
Message-ID: <188987.patch.587711f4a4d6@nixpkgs.nixlore.dev>
In-Reply-To: <188987@nixpkgs.nixlore.dev>
References: <188987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188987/commits/587711f4a4d69fe74fb42873446b96a5efc51800
X-GitHub-Login: macalinao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/solc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/solc/default.nix b/pkgs/development/compilers/solc/default.nix
index dd283918a328..52cffcb7a8ec 100644
--- a/pkgs/development/compilers/solc/default.nix
+++ b/pkgs/development/compilers/solc/default.nix
@@ -48,7 +48,7 @@ let
   meta = with lib; {
     description = "Compiler for Ethereum smart contract language Solidity";
     homepage = "https://github.com/ethereum/solidity";
-    license = licenses.gpl3;
+    license = licenses.gpl3Plus;
     maintainers = with maintainers; [ dbrock akru lionello sifmelcara ];
   };
 
