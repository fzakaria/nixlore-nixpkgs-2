From: "thielema" <git@henning-thielemann.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.lapack-ffi: remove from broken.yaml
Date: Mon, 08 Nov 2021 21:09:36 +0000
Message-ID: <145112.patch.6542059fb588@nixpkgs.nixlore.dev>
In-Reply-To: <145112@nixpkgs.nixlore.dev>
References: <145112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145112/commits/6542059fb588a0afb5f98966ca443b2d89cc7994
X-GitHub-Login: thielema
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-hackage2nix/broken.yaml        | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
index 316ae601c013..70e9cbbe83c9 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
@@ -2778,7 +2778,6 @@ broken-packages:
   - language-typescript
   - language-vhdl
   - language-webidl
-  - lapack-ffi
   - LargeCardinalHierarchy
   - Lastik
   - latest-npm-version
