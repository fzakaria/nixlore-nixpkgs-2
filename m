From: "Itai Y. Efrat" <itai3397@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.hum: broken -> unbroken
Date: Mon, 01 Feb 2021 09:38:23 +0000
Message-ID: <111538.patch.0bbee08ce35b@nixpkgs.nixlore.dev>
In-Reply-To: <111538@nixpkgs.nixlore.dev>
References: <111538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111538/commits/0bbee08ce35ba7f66b1a0a53bf214da9b23d9a86
X-GitHub-Login: iyefrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-hackage2nix.yaml | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index fa18d7507db1..cfe125dd75cc 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -6854,7 +6854,6 @@ broken-packages:
   - hugs2yc
   - hulk
   - HulkImport
-  - hum
   - human-parse
   - human-text
   - humble-prelude
