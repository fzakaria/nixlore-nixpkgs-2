From: "Daniel Smith" <daniel@polimorphic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghcjs: use exceptions-0.10.5 instead of missing 0.10.4
Date: Wed, 18 May 2022 18:12:49 +0000
Message-ID: <173523.patch.912e427b5206@nixpkgs.nixlore.dev>
In-Reply-To: <173523@nixpkgs.nixlore.dev>
References: <173523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173523/commits/912e427b5206b3eeb13f2a7444335ddd38114732
X-GitHub-Login: tysonzero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghcjs.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghcjs.nix b/pkgs/development/haskell-modules/configuration-ghcjs.nix
index c6e0e6a2c053..bab115ce6417 100644
--- a/pkgs/development/haskell-modules/configuration-ghcjs.nix
+++ b/pkgs/development/haskell-modules/configuration-ghcjs.nix
@@ -25,7 +25,7 @@ self: super:
   # GHCJS does not ship with the same core packages as GHC.
   # https://github.com/ghcjs/ghcjs/issues/676
   stm = doJailbreak self.stm_2_5_0_2;
-  exceptions = dontCheck self.exceptions_0_10_4;
+  exceptions = dontCheck self.exceptions_0_10_5;
 
 ## OTHER PACKAGES
 
