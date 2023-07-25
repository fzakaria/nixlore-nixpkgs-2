From: "Rodney Lorrimar" <dev@rodney.id.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] haskell.packages.ghc94.hnix: Add note to patch
Date: Tue, 25 Jul 2023 06:28:06 +0000
Message-ID: <245326.patch.5ff4edd3353c@nixpkgs.nixlore.dev>
In-Reply-To: <245326@nixpkgs.nixlore.dev>
References: <245326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245326/commits/5ff4edd3353c1cdc983adac0f533b127afedebdf
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/patches/hnix-compat-for-ghc-9.4.patch    | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/haskell-modules/patches/hnix-compat-for-ghc-9.4.patch b/pkgs/development/haskell-modules/patches/hnix-compat-for-ghc-9.4.patch
index 4ef748a462d3..c7322dfa3139 100644
--- a/pkgs/development/haskell-modules/patches/hnix-compat-for-ghc-9.4.patch
+++ b/pkgs/development/haskell-modules/patches/hnix-compat-for-ghc-9.4.patch
@@ -3,6 +3,11 @@ From: Rodney Lorrimar <dev@rodney.id.au>
 Date: Tue, 25 Jul 2023 16:46:36 +0800
 Subject: [PATCH] GHC 9.4 compatibility
 
+This is commit b89eed9 from haskell-nix/hnix master branch,
+backported to 0.16.
+
+The patch should be removed once hnix-0.17 is released.
+
 ---
  src/Nix/Fresh.hs | 2 +-
  src/Nix/Lint.hs  | 2 +-
