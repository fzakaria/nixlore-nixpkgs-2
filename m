From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/42] haskellPackages.xlsx: run tests again
Date: Thu, 03 Nov 2022 23:25:57 +0000
Message-ID: <199424.patch.9226c0b10b11@nixpkgs.nixlore.dev>
In-Reply-To: <199424@nixpkgs.nixlore.dev>
References: <199424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199424/commits/9226c0b10b1133fee5b9e8d68e2f68b9dc886713
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 122ab08bfa15..d1d5e5c86271 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2569,9 +2569,6 @@ self: super: {
     testTarget = "regex-tdfa-unittest";
   } super.regex-tdfa;
 
-  # Missing test files https://github.com/qrilka/xlsx/issues/165
-  xlsx = dontCheck super.xlsx;
-
   # Missing test files https://github.com/kephas/xdg-basedir-compliant/issues/1
   xdg-basedir-compliant = dontCheck super.xdg-basedir-compliant;
 
