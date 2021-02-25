From: "Jakob Leifhelm" <jakob.leifhelm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/33] haskell-language-server: ghc 8.10.3 -> ghc 8.10.4
Date: Thu, 25 Feb 2021 20:32:11 +0000
Message-ID: <114407.patch.bcadd3e19c5c@nixpkgs.nixlore.dev>
In-Reply-To: <114407@nixpkgs.nixlore.dev>
References: <114407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114407/commits/bcadd3e19c5c44af62358ea3960ab0ec3aa44f34
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/haskell/haskell-language-server/withWrapper.nix       | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/haskell/haskell-language-server/withWrapper.nix b/pkgs/development/tools/haskell/haskell-language-server/withWrapper.nix
index 4203564ae4a5..364117577bc3 100644
--- a/pkgs/development/tools/haskell/haskell-language-server/withWrapper.nix
+++ b/pkgs/development/tools/haskell/haskell-language-server/withWrapper.nix
@@ -1,4 +1,4 @@
-{ lib, supportedGhcVersions ? [ "865" "884" "8103" ], stdenv, haskellPackages
+{ lib, supportedGhcVersions ? [ "865" "884" "8104" ], stdenv, haskellPackages
 , haskell }:
 #
 # The recommended way to override this package is
