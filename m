From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] !fixup make build system happy with reference ids
Date: Wed, 09 Jun 2021 16:14:23 +0000
Message-ID: <126382.patch.82ebb2652237@nixpkgs.nixlore.dev>
In-Reply-To: <126382@nixpkgs.nixlore.dev>
References: <126382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126382/commits/82ebb26522371f69ce16593826d45a89d932addf
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/haskell.section.md | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/doc/languages-frameworks/haskell.section.md b/doc/languages-frameworks/haskell.section.md
index a80f1ea0a53c..d6050e772a87 100644
--- a/doc/languages-frameworks/haskell.section.md
+++ b/doc/languages-frameworks/haskell.section.md
@@ -15,7 +15,7 @@ support for the default compiler (currently GHC 8.10.4) and usually
 only provide a default and (if different) the latest version of
 a haskell package.
 
-## Available packages
+## Available packages {#haskell-available-packages}
 
 The compiler and most build tools are exposed at the top level:
 
@@ -58,14 +58,14 @@ version from Hackage. Sometimes alternative versions of packages
 are provided whose attribute names are their normal name with
 their version appended after an underscore, e. g. `Cabal_3_4_0_0`.
 If you are interested in details how the package set is populated,
-read the section [Package set generation](#package-set-generation).
+read the section [Package set generation](#haskell-package-set-generation).
 
 Most of the packages contained in `haskellPackages` don't actually
 build and are marked as broken semi-automatically. Most of those
 packages are deprecated or unmaintained, but sometimes packages
 that should, don't build. Very often fixing them is not a lot of
 work. How you can help with that is described in [Fixing a broken
-package](#fixing-a-broken-package).
+package](#haskell-fixing-a-broken-package).
 
 `haskellPackages` is built with our default compiler, but we also
 provide other releases of GHC and package sets built with them.
@@ -105,8 +105,12 @@ Every package set also re-exposes its GHC as `haskell.packages.*.ghc`.
 
 ## `haskellPackages.mkDerivation`
 
-## Contributing
 
-### Fixing a broken package {#fixing-a-broken-package}
 
-### Package set generation {#package-set-generation}
\ No newline at end of file
+## Overriding haskell packages {#haskell-overriding-haskell-packages}
+
+## Contributing {#haskell-contributing}
+
+### Fixing a broken package {#haskell-fixing-a-broken-package}
+
+### Package set generation {#haskell-package-set-generation}
