From: "Yvan Sraka" <yvan@sraka.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openethereum: mark as broken
Date: Wed, 06 Oct 2021 13:49:33 +0000
Message-ID: <140762.patch.b6775d6580ca@nixpkgs.nixlore.dev>
In-Reply-To: <140762@nixpkgs.nixlore.dev>
References: <140762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140762/commits/b6775d6580cae70fcbfd4ec9ccad8de67ce422d6
X-GitHub-Login: yvan-sraka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/blockchains/openethereum/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/blockchains/openethereum/default.nix b/pkgs/applications/blockchains/openethereum/default.nix
index e4d8d72fb4cb..2d98eba68a21 100644
--- a/pkgs/applications/blockchains/openethereum/default.nix
+++ b/pkgs/applications/blockchains/openethereum/default.nix
@@ -52,5 +52,6 @@ rustPlatform.buildRustPackage rec {
     license = licenses.gpl3;
     maintainers = with maintainers; [ akru xrelkd ];
     platforms = lib.platforms.unix;
+    broken = true;
   };
 }
