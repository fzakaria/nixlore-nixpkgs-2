From: "maralorn" <mail@maralorn.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell/docs: Fix a link
Date: Sun, 15 Jan 2023 21:16:16 +0000
Message-ID: <210984.patch.fecbf169e2cd@nixpkgs.nixlore.dev>
In-Reply-To: <210984@nixpkgs.nixlore.dev>
References: <210984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210984/commits/fecbf169e2cdca7dfdf2d5168fc25b95dfefd9dc
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/haskell.section.md | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/doc/languages-frameworks/haskell.section.md b/doc/languages-frameworks/haskell.section.md
index ba7dfe47bc13..9c3ac6de620e 100644
--- a/doc/languages-frameworks/haskell.section.md
+++ b/doc/languages-frameworks/haskell.section.md
@@ -159,13 +159,12 @@ on Hackage and tries to pick for every (transitive) dependency of your build
 exactly one version. Those versions need to satisfy all the version constraints
 given in the `.cabal` file of your package and all its dependencies.
 
-The Haskell builder in nixpkgs, (described in more detail in
-[#haskell-mkderivation]), does no such thing. It will simply take as input
-packages with names off the desired dependencies and just check whether they
-fulfill the version bounds and (by default, see `jailbreak`) fail if they
-don’t.
+The [Haskell builder in nixpkgs](#haskell-mkderivation) does no such thing.
+It will simply take as input packages with names off the desired dependencies
+and just check whether they fulfill the version bounds and (by default, see
+`jailbreak`) fail if they don’t.
 
-The package resolution is done by the `haskellPackages.callPackage` function,
+The package resolution is done by the `haskellPackages.callPackage` function
 which will, e.g., use `haskellPackages.aeson` for a package input of name
 `aeson`.
 While this is the default behavior, it is possible to override the dependencies
