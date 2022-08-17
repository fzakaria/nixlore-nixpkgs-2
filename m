From: "a-kenji" <aks.kenji@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] fixup! remove newline
Date: Wed, 17 Aug 2022 22:05:45 +0000
Message-ID: <187178.patch.2bc0f53824e9@nixpkgs.nixlore.dev>
In-Reply-To: <187178@nixpkgs.nixlore.dev>
References: <187178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187178/commits/2bc0f53824e91905a84a836ab0247cc532061958
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/matrix-hebbot/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/servers/matrix-hebbot/default.nix b/pkgs/servers/matrix-hebbot/default.nix
index e2b9d3c413f0..e84339e9f330 100644
--- a/pkgs/servers/matrix-hebbot/default.nix
+++ b/pkgs/servers/matrix-hebbot/default.nix
@@ -36,6 +36,4 @@ rustPlatform.buildRustPackage rec {
     license = with licenses; [ agpl3 ];
     maintainers = with maintainers; [ a-kenji ];
   };
-
 }
-
