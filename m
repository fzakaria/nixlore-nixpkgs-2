From: "Philip Munksgaard" <philip@munksgaard.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskellPackages.shake-futhark: mark as no longer broken
Date: Tue, 06 Apr 2021 12:38:21 +0000
Message-ID: <118659.patch.02d002207ffb@nixpkgs.nixlore.dev>
In-Reply-To: <118659@nixpkgs.nixlore.dev>
References: <118659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118659/commits/02d002207ffb24f2c9a32901e4564870712b846e
X-GitHub-Login: Munksgaard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-hackage2nix.yaml | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index 6ff129c40412..7ab1d8f2f68a 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -10009,7 +10009,6 @@ broken-packages:
   - shake-cabal-build
   - shake-dhall
   - shake-extras
-  - shake-futhark
   - shake-minify
   - shake-pack
   - shake-path
