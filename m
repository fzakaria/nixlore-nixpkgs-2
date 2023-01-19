From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python310Packages.bip_utils: add meta.changelog
Date: Thu, 19 Jan 2023 21:02:01 +0000
Message-ID: <211652.patch.aed8509ecbf4@nixpkgs.nixlore.dev>
In-Reply-To: <211652@nixpkgs.nixlore.dev>
References: <211652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211652/commits/aed8509ecbf4058b049fabf4b8327954adde41a0
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bip_utils/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/bip_utils/default.nix b/pkgs/development/python-modules/bip_utils/default.nix
index 5a79195fd8c1..153bd4f645ea 100644
--- a/pkgs/development/python-modules/bip_utils/default.nix
+++ b/pkgs/development/python-modules/bip_utils/default.nix
@@ -41,6 +41,7 @@ buildPythonPackage rec {
   ];
 
   meta = {
+    changelog = "https://github.com/ebellocchia/bip_utils/blob/${src.rev}/CHANGELOG.md";
     description = "Implementation of BIP39, BIP32, BIP44, BIP49 and BIP84 for wallet seeds, keys and addresses generation";
     homepage = "https://github.com/ebellocchia/bip_utils";
     license = with lib.licenses; [ mit ];
