From: "danielstaleiny" <danielstaleiny@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.postgrest: broken -> unbroken Tested on NixOS
Date: Mon, 01 Feb 2021 08:06:25 +0000
Message-ID: <111527.patch.d6c6ee3ac507@nixpkgs.nixlore.dev>
In-Reply-To: <111527@nixpkgs.nixlore.dev>
References: <111527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111527/commits/d6c6ee3ac507e8b590f3bd27d0f2b0c06eebbed6
X-GitHub-Login: danielstaleiny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-hackage2nix.yaml | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index fa18d7507db1..a19b005d52c6 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -8963,7 +8963,6 @@ broken-packages:
   - postgresql-tx-squeal
   - postgresql-tx-squeal-compat-simple
   - postgresql-typed-lifted
-  - postgrest
   - postgrest-ws
   - postie
   - postmark
