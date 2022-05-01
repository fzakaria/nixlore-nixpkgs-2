From: "Madoura" <madouura@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/23] nixos/tests/sourcehut: if using grub, enable grub
Date: Sun, 01 May 2022 15:25:52 +0000
Message-ID: <171149.patch.c585c3a3de02@nixpkgs.nixlore.dev>
In-Reply-To: <171149@nixpkgs.nixlore.dev>
References: <171149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171149/commits/c585c3a3de029b4eddced461c6216276b7216ffb
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/sourcehut.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/sourcehut.nix b/nixos/tests/sourcehut.nix
index 34a60247e00e..d6c3f7c5108a 100644
--- a/nixos/tests/sourcehut.nix
+++ b/nixos/tests/sourcehut.nix
@@ -83,6 +83,7 @@ let
           ];
           boot.loader = {
             grub = {
+              enable = true;
               version = 2;
               device = "/dev/vda";
             };
