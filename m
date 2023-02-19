From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsCross.ghcjs.haskell.packages.ghcHEAD.ghc on x86_64-darwin
Date: Sun, 19 Feb 2023 11:08:11 +0000
Message-ID: <217127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217127
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Build `pkgsCross.ghcjs.haskell.packages.ghcHEAD.ghc` on x86_64-darwin.

Note that this may be an upstream problem – unclear at the moment.

### Build log

```
unpacking sources
unpacking source archive /nix/store/q0i8nlnzirljzx8rzay8rj2p3y64kxxb-ghc-a5bd0eb
source root is ghc-a5bd0eb
patching sources
patching script interpreter paths in .
./validate: interpreter directive changed from "#!/bin/sh" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/sh"
./install-sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/sh"
./.gitlab/test-metrics.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/bash"
./.gitlab/ci.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/bash"
./.gitlab/upload_ghc_libs.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/4msj4kpnvqdg2a75x9m44xspas5ynzrd-python3-3.10.9/bin/python3"
./hadrian/lint: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/bash"
./hadrian/build-cabal: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/bash"
./hadrian/build-stack: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/bash"
./hadrian/bootstrap/bootstrap.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/4msj4kpnvqdg2a75x9m44xspas5ynzrd-python3-3.10.9/bin/python3"
./hadrian/ghci-cabal.in: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/sh"
./hadrian/ghci-multi-cabal.in: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/sh"
./hadrian/completion.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/bash"
./hadrian/build-stack-nix: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/bash"
./hadrian/ghci-stack.in: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/sh"
./hadrian/build: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/bash"
./hadrian/ghci: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/bash"
./hadrian/ghci-multi: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/bash"
./hadrian/hie-bios: interpreter directive changed from "#! /usr/bin/env bash" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/bash"
./boot: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/4msj4kpnvqdg2a75x9m44xspas5ynzrd-python3-3.10.9/bin/python3"
./rts/gen_event_types.py: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/4msj4kpnvqdg2a75x9m44xspas5ynzrd-python3-3.10.9/bin/python"
./testsuite/tests/unboxedsums/GenManyUbxSums.hs: interpreter directive changed from "#!/usr/bin/env runghc" to "/nix/store/1wghym7hnl9iv21gswi29d0rdx416yzy-ghc-binary-9.2.4/bin/runghc"
./testsuite/tests/driver/T12983/build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/bash"
./testsuite/tests/driver/T16521/check.sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/sh"
./testsuite/tests/driver/j-space/genJspace: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/bash"
./testsuite/tests/llvm/should_run/subsections_via_symbols/subsections_via_symbols-libtool-quiet: interpreter directive changed from "#!/bin/sh" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/sh"
./testsuite/tests/pmcheck/should_compile/genT.py: interpreter directive changed from "#! /usr/bin/env python3" to "/nix/store/4msj4kpnvqdg2a75x9m44xspas5ynzrd-python3-3.10.9/bin/python3"
./testsuite/tests/pmcheck/should_compile/genS.py: interpreter directive changed from "#! /usr/bin/env python3" to "/nix/store/4msj4kpnvqdg2a75x9m44xspas5ynzrd-python3-3.10.9/bin/python3"
./testsuite/tests/pmcheck/should_compile/genV.py: interpreter directive changed from "#! /usr/bin/env python3" to "/nix/store/4msj4kpnvqdg2a75x9m44xspas5ynzrd-python3-3.10.9/bin/python3"
./testsuite/tests/pmcheck/should_compile/genG: interpreter directive changed from "#!/bin/sh" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/sh"
./testsuite/tests/linters/regex-linters/check-version-number.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/bash"
./testsuite/tests/linters/regex-linters/check-rts-includes.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/4msj4kpnvqdg2a75x9m44xspas5ynzrd-python3-3.10.9/bin/python3"
./testsuite/tests/linters/regex-linters/check-makefiles.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/4msj4kpnvqdg2a75x9m44xspas5ynzrd-python3-3.10.9/bin/python3"
./testsuite/tests/linters/regex-linters/check-changelogs.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/bash"
./testsuite/tests/linters/checkUniques/check-uniques.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/4msj4kpnvqdg2a75x9m44xspas5ynzrd-python3-3.10.9/bin/python3"
./testsuite/tests/perf/compiler/genMultiLayerModulesTH: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/bash"
./testsuite/tests/perf/compiler/genMultiLayerModulesDefs: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/bash"
./testsuite/tests/perf/compiler/genMultiComp.py: interpreter directive changed from "#! /usr/bin/env python" to "/nix/store/4msj4kpnvqdg2a75x9m44xspas5ynzrd-python3-3.10.9/bin/python"
./testsuite/tests/perf/compiler/genT13719: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/bash"
./testsuite/tests/perf/compiler/genMatchingTest: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/bash"
./testsuite/tests/perf/compiler/genT14697: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/bash"
./testsuite/tests/perf/compiler/genMultiLayerModules: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/bash"
./testsuite/tests/perf/compiler/genT13701: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/bash"
./testsuite/tests/perf/compiler/genMultiLayerModulesNoCode: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/bash"
./testsuite/tests/perf/compiler/genT14766.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/4msj4kpnvqdg2a75x9m44xspas5ynzrd-python3-3.10.9/bin/python3"
./testsuite/tests/perf/compiler/T12545.measure.sh: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/sh"
./libffi-tarballs/mk-snapshot.sh: interpreter directive changed from "#!/bin/bash -e" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/bash -e"
./libraries/ghc-bignum/gmp/ln: interpreter directive changed from "#!/bin/sh" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/sh"
./libraries/ghc-bignum/gmp/gmp-tarballs/build-nodoc-tarball: interpreter directive changed from "#!/bin/sh" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/sh"
./libraries/ghc-bignum/install-sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/sh"
./libraries/stm/tests/runtests.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/bash"
./libraries/directory/tools/retry: interpreter directive changed from "#!/bin/sh" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/sh"
./libraries/directory/tools/testscript: interpreter directive changed from "#!/bin/sh" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/sh"
./libraries/directory/tools/vercmp: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/4msj4kpnvqdg2a75x9m44xspas5ynzrd-python3-3.10.9/bin/python"
./libraries/directory/tools/testctl: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/4msj4kpnvqdg2a75x9m44xspas5ynzrd-python3-3.10.9/bin/python"
./libraries/time/format-all: interpreter directive changed from "#!/bin/bash -e" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/bash -e"
./libraries/time/fullcheck: interpreter directive changed from "#!/bin/bash -e" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/bash -e"
./libraries/time/build: interpreter directive changed from "#!/bin/bash -e" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/bash -e"
./libraries/unix/install-sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/sh"
./libraries/unix/config.guess: interpreter directive changed from "#! /bin/sh" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/sh"
./libraries/unix/config.sub: interpreter directive changed from "#! /bin/sh" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/sh"
./libraries/binary/Setup.lhs: interpreter directive changed from "#!/usr/bin/env runhaskell" to "/nix/store/1wghym7hnl9iv21gswi29d0rdx416yzy-ghc-binary-9.2.4/bin/runhaskell"
./libraries/containers/containers-tests/benchmarks/bench-cmp.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/sh"
./libraries/containers/containers-tests/benchmarks/bench-cmp.pl: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/41m2nadd7axvmkziaqhhban1fv0nlp37-perl-5.36.0/bin/perl"
./libraries/text/tests/literal-rule-test.sh: interpreter directive changed from "#!/bin/bash -e" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/bash -e"
./libraries/text/scripts/regenerate.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/bash"
./libraries/base/tools/ucd2haskell/ucd.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/sh"
./libraries/base/tests/enum_processor.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/4msj4kpnvqdg2a75x9m44xspas5ynzrd-python3-3.10.9/bin/python3"
./libraries/Cabal/validate.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/sh"
./libraries/Cabal/.gitlab/ci.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/bash"
./libraries/Cabal/bootstrap/bootstrap.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/4msj4kpnvqdg2a75x9m44xspas5ynzrd-python3-3.10.9/bin/python3"
./libraries/Cabal/cabal-testsuite/PackageTests/AutoconfBadPaths/configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/sh"
./libraries/Cabal/cabal-testsuite/PackageTests/BuildTools/Foreign/my-foreign-preprocessor: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/sh"
./libraries/Cabal/cabal-testsuite/PackageTests/GhcPkgGuess/Symlink/bin/ghc-pkg: interpreter directive changed from "#!/bin/sh" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/sh"
./libraries/Cabal/cabal-testsuite/PackageTests/GhcPkgGuess/Symlink/bin/ghc: interpreter directive changed from "#!/bin/sh" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/sh"
./libraries/Cabal/cabal-testsuite/PackageTests/GhcPkgGuess/SameDirectory/ghc-pkg: interpreter directive changed from "#!/bin/sh" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/sh"
./libraries/Cabal/cabal-testsuite/PackageTests/GhcPkgGuess/SameDirectory/ghc: interpreter directive changed from "#!/bin/sh" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/sh"
./libraries/Cabal/cabal-testsuite/PackageTests/GhcPkgGuess/SameDirectoryVersion/ghc-pkg-7.10: interpreter directive changed from "#!/bin/sh" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/sh"
./libraries/Cabal/cabal-testsuite/PackageTests/GhcPkgGuess/SameDirectoryVersion/ghc-7.10: interpreter directive changed from "#!/bin/sh" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/sh"
./libraries/Cabal/cabal-testsuite/PackageTests/GhcPkgGuess/SymlinkVersion/bin/ghc-pkg-ghc-7.10: interpreter directive changed from "#!/bin/sh" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/sh"
./libraries/Cabal/cabal-testsuite/PackageTests/GhcPkgGuess/SymlinkVersion/bin/ghc-7.10: interpreter directive changed from "#!/bin/sh" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/sh"
./libraries/Cabal/cabal-testsuite/PackageTests/GhcPkgGuess/SameDirectoryGhcVersion/ghc-pkg-ghc-7.10: interpreter directive changed from "#!/bin/sh" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/sh"
./libraries/Cabal/cabal-testsuite/PackageTests/GhcPkgGuess/SameDirectoryGhcVersion/ghc-7.10: interpreter directive changed from "#!/bin/sh" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/sh"
./libraries/Cabal/cabal-testsuite/PackageTests/GhcPkgGuess/SymlinkGhcVersion/bin/ghc-pkg-7.10: interpreter directive changed from "#!/bin/sh" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/sh"
./libraries/Cabal/cabal-testsuite/PackageTests/GhcPkgGuess/SymlinkGhcVersion/bin/ghc-7.10: interpreter directive changed from "#!/bin/sh" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/sh"
./libraries/Cabal/cabal-testsuite/PackageTests/CCompilerOverride/custom-cc: interpreter directive changed from "#!/bin/bash" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/bash"
./libraries/Cabal/cabal-testsuite/PackageTests/GHCJS/BuildRunner/scripts/fake-ghcjs.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/bash"
./libraries/Cabal/cabal-testsuite/PackageTests/GHCJS/BuildRunner/scripts/ghcjs-pkg: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/bash"
./libraries/Cabal/cabal-testsuite/PackageTests/Regression/T5386/configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/sh"
./libraries/Cabal/Cabal/misc/gen-authors.sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/sh"
./libraries/Cabal/Cabal/misc/travis-diff-files.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/sh"
./config.guess: interpreter directive changed from "#! /bin/sh" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/sh"
./utils/check-exact/run.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/sh"
./utils/llvm-targets/gen-data-layout.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/bash"
./utils/vagrant/bootstrap-rhel.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/sh"
./utils/vagrant/bootstrap-deb.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/sh"
./utils/update-autoconf.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/bash"
./utils/haddock/Setup.lhs: interpreter directive changed from "#!/usr/bin/env runhaskell" to "/nix/store/1wghym7hnl9iv21gswi29d0rdx416yzy-ghc-binary-9.2.4/bin/runhaskell"
./utils/haddock/hypsrc-test/run: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/bash"
./utils/haddock/latex-test/run: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/bash"
./utils/haddock/html-test/run: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/bash"
./utils/haddock/haddock-api/Setup.lhs: interpreter directive changed from "#!/usr/bin/env runhaskell" to "/nix/store/1wghym7hnl9iv21gswi29d0rdx416yzy-ghc-binary-9.2.4/bin/runhaskell"
./utils/haddock/hoogle-test/run: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/bash"
./utils/haddock/haddock-test/Setup.lhs: interpreter directive changed from "#!/usr/bin/env runhaskell" to "/nix/store/1wghym7hnl9iv21gswi29d0rdx416yzy-ghc-binary-9.2.4/bin/runhaskell"
./utils/verify-release/verify-packages.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/bash"
./docs/users_guide/compare-flags.py: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/4msj4kpnvqdg2a75x9m44xspas5ynzrd-python3-3.10.9/bin/python"
./distrib/mkDocs/mkDocs: interpreter directive changed from "#!/bin/sh" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/sh"
./config.sub: interpreter directive changed from "#! /bin/sh" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/sh"
./mk/detect-cpu-count.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/sh"
./mk/get-win32-tarballs.py: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/4msj4kpnvqdg2a75x9m44xspas5ynzrd-python3-3.10.9/bin/python"
./mk/relpath.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/sh"
./mk/install_script.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/sh"
./nofib/easy.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/sh"
./nofib/shootout/fasta/boot.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/bash"
./nofib/shootout/reverse-complement/boot.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/bash"
./nofib/shootout/k-nucleotide/boot.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/bash"
./nofib/spectral/awards/boot.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/bash"
./nofib/spectral/banner/boot.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/bash"
./libffi/ln: interpreter directive changed from "#!/bin/sh" to "/nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/sh"
configuring
Booting .
Booting libraries/ghc-bignum/
Booting libraries/directory/
Booting libraries/time/
Booting libraries/terminfo/
Booting libraries/unix/
Booting libraries/base/
Booting libraries/process/
configure.ac:3: warning: The macro `AC_HELP_STRING' is obsolete.
configure.ac:3: You should run autoupdate.
./lib/autoconf/general.m4:204: AC_HELP_STRING is expanded from...
./lib/autoconf/general.m4:1553: AC_ARG_WITH is expanded from...
configure.ac:3: the top level
configure.ac:90: warning: The macro `AC_CONFIG_HEADER' is obsolete.
configure.ac:90: You should run autoupdate.
./lib/autoconf/status.m4:719: AC_CONFIG_HEADER is expanded from...
configure.ac:90: the top level
configure.ac:92: warning: The macro `AC_CONFIG_HEADER' is obsolete.
configure.ac:92: You should run autoupdate.
./lib/autoconf/status.m4:719: AC_CONFIG_HEADER is expanded from...
configure.ac:92: the top level
configure.ac:1009: warning: The macro `AC_TRY_RUN' is obsolete.
configure.ac:1009: You should run autoupdate.
./lib/autoconf/general.m4:2997: AC_TRY_RUN is expanded from...
lib/m4sugar/m4sh.m4:692: _AS_IF_ELSE is expanded from...
lib/m4sugar/m4sh.m4:699: AS_IF is expanded from...
./lib/autoconf/general.m4:2249: AC_CACHE_VAL is expanded from...
./lib/autoconf/general.m4:2270: AC_CACHE_CHECK is expanded from...
m4/fp_check_timer_create.m4:5: FP_CHECK_TIMER_CREATE is expanded from...
configure.ac:1009: the top level
configure flags: --prefix=/nix/store/2s9n31dmnz8f757j4p61jwv30rmrs8ky-js-unknown-ghcjs-ghc-native-bignum-9.7.20221224 --bindir=/nix/store/2s9n31dmnz8f757j4p61jwv30rmrs8ky-js-unknown-ghcjs-ghc-native-bignum-9.7.20221224/bin --sbindir=/nix/store/2s9n31dmnz8f757j4p61jwv30rmrs8ky-js-unknown-ghcjs-ghc-native-bignum-9.7.20221224/sbin --includedir=/nix/store/2s9n31dmnz8f757j4p61jwv30rmrs8ky-js-unknown-ghcjs-ghc-native-bignum-9.7.20221224/include --oldincludedir=/nix/store/2s9n31dmnz8f757j4p61jwv30rmrs8ky-js-unknown-ghcjs-ghc-native-bignum-9.7.20221224/include --mandir=/nix/store/2s9n31dmnz8f757j4p61jwv30rmrs8ky-js-unknown-ghcjs-ghc-native-bignum-9.7.20221224/share/man --infodir=/nix/store/2s9n31dmnz8f757j4p61jwv30rmrs8ky-js-unknown-ghcjs-ghc-native-bignum-9.7.20221224/share/info --docdir=/nix/store/8cfn3hbrwhymmygwjja576qiv0g5kql2-js-unknown-ghcjs-ghc-native-bignum-9.7.20221224-doc/share/doc/js-unknown-ghcjs-ghc-native-bignum --libdir=/nix/store/2s9n31dmnz8f757j4p61jwv30rmrs8ky-js-unknown-ghcjs-ghc-native-bignum-9.7.20221224/lib --libexecdir=/nix/store/2s9n31dmnz8f757j4p61jwv30rmrs8ky-js-unknown-ghcjs-ghc-native-bignum-9.7.20221224/libexec --localedir=/nix/store/2s9n31dmnz8f757j4p61jwv30rmrs8ky-js-unknown-ghcjs-ghc-native-bignum-9.7.20221224/share/locale --datadir=\$doc/share/doc/ghc --with-curses-includes=/nix/store/si1ck8acphbcryw466cp0i7rc2bsaxkp-ncurses-6.4-dev/include --with-curses-libraries=/nix/store/48qqarlvdwgi40jffm97nlzb9c10cm91-ncurses-6.4/lib --enable-bootstrap-with-devel-snapshot --build=x86_64-apple-darwin --host=x86_64-apple-darwin --target=js-unknown-ghcjs
configure: ./configure --prefix=/nix/store/2s9n31dmnz8f757j4p61jwv30rmrs8ky-js-unknown-ghcjs-ghc-native-bignum-9.7.20221224 --bindir=/nix/store/2s9n31dmnz8f757j4p61jwv30rmrs8ky-js-unknown-ghcjs-ghc-native-bignum-9.7.20221224/bin --sbindir=/nix/store/2s9n31dmnz8f757j4p61jwv30rmrs8ky-js-unknown-ghcjs-ghc-native-bignum-9.7.20221224/sbin --includedir=/nix/store/2s9n31dmnz8f757j4p61jwv30rmrs8ky-js-unknown-ghcjs-ghc-native-bignum-9.7.20221224/include --oldincludedir=/nix/store/2s9n31dmnz8f757j4p61jwv30rmrs8ky-js-unknown-ghcjs-ghc-native-bignum-9.7.20221224/include --mandir=/nix/store/2s9n31dmnz8f757j4p61jwv30rmrs8ky-js-unknown-ghcjs-ghc-native-bignum-9.7.20221224/share/man --infodir=/nix/store/2s9n31dmnz8f757j4p61jwv30rmrs8ky-js-unknown-ghcjs-ghc-native-bignum-9.7.20221224/share/info --docdir=/nix/store/8cfn3hbrwhymmygwjja576qiv0g5kql2-js-unknown-ghcjs-ghc-native-bignum-9.7.20221224-doc/share/doc/js-unknown-ghcjs-ghc-native-bignum --libdir=/nix/store/2s9n31dmnz8f757j4p61jwv30rmrs8ky-js-unknown-ghcjs-ghc-native-bignum-9.7.20221224/lib --libexecdir=/nix/store/2s9n31dmnz8f757j4p61jwv30rmrs8ky-js-unknown-ghcjs-ghc-native-bignum-9.7.20221224/libexec --localedir=/nix/store/2s9n31dmnz8f757j4p61jwv30rmrs8ky-js-unknown-ghcjs-ghc-native-bignum-9.7.20221224/share/locale --datadir=$doc/share/doc/ghc --with-curses-includes=/nix/store/si1ck8acphbcryw466cp0i7rc2bsaxkp-ncurses-6.4-dev/include --with-curses-libraries=/nix/store/48qqarlvdwgi40jffm97nlzb9c10cm91-ncurses-6.4/lib --enable-bootstrap-with-devel-snapshot --build=x86_64-apple-darwin --host=x86_64-apple-darwin --target=js-unknown-ghcjs
checking for gfind... no
checking for find... /nix/store/12xj3dhc3c4d7kcrz3d522kfsyifqqgj-findutils-4.9.0/bin/find
checking for sort... /nix/store/a7ycw0qib9yjdxmdx56n80mvm28x5vrb-coreutils-9.1/bin/sort
checking for GHC version date... given 9.7.20221224
checking for GHC Git commit id... given a5bd0eb8dd1d03c54e1b0b476ebbc4cc886d6f19
checking for ghc... /nix/store/1wghym7hnl9iv21gswi29d0rdx416yzy-ghc-binary-9.2.4/bin/ghc
checking version of ghc... 9.2.4
checking build system type... x86_64-apple-darwin
checking host system type... x86_64-apple-darwin
checking target system type... js-unknown-ghcjs
configure: GHC build : x86_64-apple-darwin
configure: GHC host : x86_64-apple-darwin
configure: GHC target : js-unknown-ghcjs
checking for sh... /nix/store/69yz72wwqfz7wbx1k2pd1f29wqzh3irl-bash-5.2-p15/bin/sh
checking whether target supports a registerised ABI... yes
checking whether target supports tables next to code... yes
checking for path to top of build tree... /private/tmp/nix-build-js-unknown-ghcjs-ghc-native-bignum-9.7.20221224.drv-0/ghc-a5bd0eb
checking for js-unknown-ghcjs-gcc... /nix/store/smvbxf3ksn64l8p1msbkj3namqyq9x81-emscripten-3.1.24/bin/emcc
checking for js-unknown-ghcjs-g++... /nix/store/smvbxf3ksn64l8p1msbkj3namqyq9x81-emscripten-3.1.24/bin/em++
checking for js-unknown-ghcjs-nm... /nix/store/jlwckdfsra6jb43sj3nd5ai02nbpkpar-emscripten-llvm-3.1.24/bin/llvm-nm
checking for js-unknown-ghcjs-ar... /nix/store/smvbxf3ksn64l8p1msbkj3namqyq9x81-emscripten-3.1.24/bin/emar
checking for js-unknown-ghcjs-ranlib... /nix/store/smvbxf3ksn64l8p1msbkj3namqyq9x81-emscripten-3.1.24/bin/emranlib
checking for js-unknown-ghcjs-objdump... no
checking for objdump... no
checking for js-unknown-ghcjs-dllwrap... no
checking for dllwrap... no
checking for js-unknown-ghcjs-windres... no
checking for windres... no
checking for js-unknown-ghcjs-genlib... no
checking for genlib... no
checking for js-unknown-ghcjs-cc... /nix/store/smvbxf3ksn64l8p1msbkj3namqyq9x81-emscripten-3.1.24/bin/emcc
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables... 
checking whether we are cross compiling... yes
checking for suffix of object files... o
checking whether the compiler supports GNU C... yes
checking whether /nix/store/smvbxf3ksn64l8p1msbkj3namqyq9x81-emscripten-3.1.24/bin/emcc accepts -g... yes
checking for /nix/store/smvbxf3ksn64l8p1msbkj3namqyq9x81-emscripten-3.1.24/bin/emcc option to enable C11 features... none needed
checking whether the compiler supports GNU C++... yes
checking whether /nix/store/smvbxf3ksn64l8p1msbkj3namqyq9x81-emscripten-3.1.24/bin/em++ accepts -g... yes
checking for /nix/store/smvbxf3ksn64l8p1msbkj3namqyq9x81-emscripten-3.1.24/bin/em++ option to enable C++11 features... none needed
checking for stdio.h... yes
checking for stdlib.h... yes
checking for string.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for strings.h... yes
checking for sys/stat.h... yes
checking for sys/types.h... yes
checking for unistd.h... yes
checking for wchar.h... yes
checking for minix/config.h... no
checking for vfork.h... no
checking whether it is safe to define __EXTENSIONS__... yes
checking whether _XOPEN_SOURCE should be defined... no
checking how to run the C preprocessor... /nix/store/smvbxf3ksn64l8p1msbkj3namqyq9x81-emscripten-3.1.24/bin/emcc -E
checking for js-unknown-ghcjs-ld... /nix/store/smvbxf3ksn64l8p1msbkj3namqyq9x81-emscripten-3.1.24/bin/emcc
checking for ld.gold object merging bug (binutils 22266)... checking whether ld is GNU ld... YES
./configure: line 9752: FP_PROG_LD_BUILD_ID: command not found
checking whether ld understands -no_compact_unwind... yes
checking whether ld understands -filelist... no
checking for js-unknown-ghcjs-nm... /nix/store/jlwckdfsra6jb43sj3nd5ai02nbpkpar-emscripten-llvm-3.1.24/bin/llvm-nm
checking for js-unknown-ghcjs-ranlib... /nix/store/smvbxf3ksn64l8p1msbkj3namqyq9x81-emscripten-3.1.24/bin/emranlib
checking for js-unknown-ghcjs-strip... /nix/store/smvbxf3ksn64l8p1msbkj3namqyq9x81-emscripten-3.1.24/bin/emstrip
checking for js-unknown-ghcjs-otool... no
checking for js-unknown-ghcjs-install_name_tool... no
checking for js-unknown-ghcjs-clang... no
checking for gawk... gawk
checking for js-unknown-ghcjs-llc-14... no
checking for js-unknown-ghcjs-llc-14.0... no
checking for js-unknown-ghcjs-llc14... no
checking for js-unknown-ghcjs-llc-13... no
checking for js-unknown-ghcjs-llc-13.0... no
checking for js-unknown-ghcjs-llc13... no
checking for js-unknown-ghcjs-llc-12... no
checking for js-unknown-ghcjs-llc-12.0... no
checking for js-unknown-ghcjs-llc12... no
checking for js-unknown-ghcjs-llc-11... no
checking for js-unknown-ghcjs-llc-11.0... no
checking for js-unknown-ghcjs-llc11... no
checking for js-unknown-ghcjs-llc-10... no
checking for js-unknown-ghcjs-llc-10.0... no
checking for js-unknown-ghcjs-llc10... no
checking for js-unknown-ghcjs-llc... no
checking for llc-14... no
checking for llc-14.0... no
checking for llc14... no
checking for llc-13... no
checking for llc-13.0... no
checking for llc13... no
checking for llc-12... no
checking for llc-12.0... no
checking for llc12... no
checking for llc-11... no
checking for llc-11.0... no
checking for llc11... no
checking for llc-10... no
checking for llc-10.0... no
checking for llc10... no
checking for llc... no
checking for js-unknown-ghcjs-opt-14... no
checking for js-unknown-ghcjs-opt-14.0... no
checking for js-unknown-ghcjs-opt14... no
checking for js-unknown-ghcjs-opt-13... no
checking for js-unknown-ghcjs-opt-13.0... no
checking for js-unknown-ghcjs-opt13... no
checking for js-unknown-ghcjs-opt-12... no
checking for js-unknown-ghcjs-opt-12.0... no
checking for js-unknown-ghcjs-opt12... no
checking for js-unknown-ghcjs-opt-11... no
checking for js-unknown-ghcjs-opt-11.0... no
checking for js-unknown-ghcjs-opt11... no
checking for js-unknown-ghcjs-opt-10... no
checking for js-unknown-ghcjs-opt-10.0... no
checking for js-unknown-ghcjs-opt10... no
checking for js-unknown-ghcjs-opt... no
checking for opt-14... no
checking for opt-14.0... no
checking for opt14... no
checking for opt-13... no
checking for opt-13.0... no
checking for opt13... no
checking for opt-12... no
checking for opt-12.0... no
checking for opt12... no
checking for opt-11... no
checking for opt-11.0... no
checking for opt11... no
checking for opt-10... no
checking for opt-10.0... no
checking for opt10... no
checking for opt... no
configure: Creating links for headers shared by the RTS and compiler
configure: done.
configure: Creating links for in-tree file handling routines
configure: Routines in place. Packages can now be build normally.
configure: Creating links for ghci wrapper
configure: done.
checking whether #! works in shell scripts... yes
checking version of gcc... checking version of gcc... 14.0.6
14.0.6
checking whether CC supports -no-pie... no
checking whether C compiler supports __atomic_ builtins... yes
checking whether -latomic is needed for sub-word-sized atomic operations... no
checking whether -latomic is needed for 64-bit atomic operations... no
checking for extra options to pass gcc when compiling via C... 
checking whether C compiler has an LLVM back end... yes
checking Setting up CFLAGS, LDFLAGS, IGNORE_LINKER_LD_FLAGS and CPPFLAGS... done
checking Setting up CONF_CC_OPTS_STAGE0, CONF_GCC_LINKER_OPTS_STAGE0, CONF_LD_LINKER_OPTS_STAGE0 and CONF_CPP_OPTS_STAGE0... done
checking Setting up CONF_CC_OPTS_STAGE1, CONF_GCC_LINKER_OPTS_STAGE1, CONF_LD_LINKER_OPTS_STAGE1 and CONF_CPP_OPTS_STAGE1... done
checking Setting up CONF_CC_OPTS_STAGE2, CONF_GCC_LINKER_OPTS_STAGE2, CONF_LD_LINKER_OPTS_STAGE2 and CONF_CPP_OPTS_STAGE2... done
checking whether clang supports --target... no
checking whether /nix/store/smvbxf3ksn64l8p1msbkj3namqyq9x81-emscripten-3.1.24/bin/emcc supports --target... no
checking whether /nix/store/smvbxf3ksn64l8p1msbkj3namqyq9x81-emscripten-3.1.24/bin/emcc supports --target... no
checking for .subsections_via_symbols... no
checking whether your assembler supports .ident directive... yes
checking for GNU non-executable stack support... no
checking for a working context diff... diff -U 1
checking for a BSD-compatible install... /nix/store/a7ycw0qib9yjdxmdx56n80mvm28x5vrb-coreutils-9.1/bin/install -c
checking whether /nix/store/smvbxf3ksn64l8p1msbkj3namqyq9x81-emscripten-3.1.24/bin/emar is GNU ar... no
checking for ar arguments... qcls
checking whether /nix/store/smvbxf3ksn64l8p1msbkj3namqyq9x81-emscripten-3.1.24/bin/emar supports @file... yes
checking whether /nix/store/smvbxf3ksn64l8p1msbkj3namqyq9x81-emscripten-3.1.24/bin/emar supports -L... yes
checking for js-unknown-ghcjs-ranlib... (cached) /nix/store/smvbxf3ksn64l8p1msbkj3namqyq9x81-emscripten-3.1.24/bin/emranlib
checking whether ln -s works... yes
checking for gsed... no
checking for sed... /nix/store/dyf0l57fz6g8f7a2n6gnfqa5zycyi8cg-gnused-4.9/bin/sed
checking for time... no
checking for gnutar... no
checking for gtar... no
checking for tar... /nix/store/2bmqb300hh5aq2lhljj0ysjbvb0g80fs-gnutar-1.34/bin/tar
checking for gpatch... no
checking for patch... /nix/store/19nn0swd6j4daz5f0603yf08pwljh1v0-patch-2.7.6/bin/patch
checking for autoreconf... /nix/store/izrg4lj1wwaf2qv3ng689gv5jvhjvj1i-autoconf-2.71/bin/autoreconf
checking for dtrace... no
checking for HsColour... /nix/store/zpkx1crx7qbyx3vh7wrbwzxjhp286nkc-hscolour-1.24.4/bin/HsColour
checking for sphinx-build... no
checking for version of sphinx-build... 
configure: WARNING: Sphinx version 1.0.0 or later is required to build documentation
checking for xelatex... no
checking for makeindex... no
checking for git... no
checking for makeinfo... no
checking for cabal... no
checking for python3... /nix/store/4msj4kpnvqdg2a75x9m44xspas5ynzrd-python3-3.10.9/bin/python
checking for ghc-pkg matching /nix/store/1wghym7hnl9iv21gswi29d0rdx416yzy-ghc-binary-9.2.4/bin/ghc... /nix/store/1wghym7hnl9iv21gswi29d0rdx416yzy-ghc-binary-9.2.4/bin/ghc-pkg
checking for happy... /nix/store/2288c6fnng386ahhgd00xhbqbaw5q1km-happy-1.20.1.1/bin/happy
checking for version of happy... 1.20.1.1
checking for alex... /nix/store/ywvkm1dbxxzvv74agqcswkl157m5a0fg-alex-3.2.7.1/bin/alex
checking for version of alex... 3.2.7.1
checking for special C compiler options needed for large files... no
checking for _FILE_OFFSET_BITS value needed for large files... no
checking for ctype.h... yes
checking for dirent.h... yes
checking for dlfcn.h... yes
checking for errno.h... yes
checking for fcntl.h... yes
checking for grp.h... yes
checking for limits.h... yes
checking for locale.h... yes
checking for nlist.h... no
checking for pthread.h... yes
checking for pwd.h... yes
checking for signal.h... yes
checking for sys/param.h... yes
checking for sys/mman.h... yes
checking for sys/resource.h... yes
checking for sys/select.h... yes
checking for sys/time.h... yes
checking for sys/timeb.h... yes
checking for sys/timerfd.h... no
checking for sys/timers.h... no
checking for sys/times.h... yes
checking for sys/utsname.h... yes
checking for sys/wait.h... yes
checking for termios.h... yes
checking for utime.h... yes
checking for windows.h... no
checking for winsock.h... no
checking for sched.h... yes
checking for sys/cpuset.h... no
checking for /nix/store/smvbxf3ksn64l8p1msbkj3namqyq9x81-emscripten-3.1.24/bin/emcc options needed to detect all undeclared functions... none needed
checking whether environ is declared... yes
checking for long long... yes
checking size of char... 1
checking for char... yes
checking alignment of char... 1
checking size of double... 8
checking for double... yes
checking alignment of double... 8
checking size of float... 4
checking for float... yes
checking alignment of float... 4
checking size of int... 4
checking for int... yes
checking alignment of int... 4
checking size of long... 4
checking for long... yes
checking alignment of long... 4
checking size of long long... 8
checking for long long... (cached) yes
checking alignment of long long... 8
checking size of short... 2
checking for short... yes
checking alignment of short... 2
checking size of unsigned char... 1
checking for unsigned char... yes
checking alignment of unsigned char... 1
checking size of unsigned int... 4
checking for unsigned int... yes
checking alignment of unsigned int... 4
checking size of unsigned long... 4
checking for unsigned long... yes
checking alignment of unsigned long... 4
checking size of unsigned long long... 8
checking for unsigned long long... yes
checking alignment of unsigned long long... 8
checking size of unsigned short... 2
checking for unsigned short... yes
checking alignment of unsigned short... 2
checking size of void *... 4
checking for void *... yes
checking alignment of void *... 4
checking size of int8_t... 1
checking for int8_t... yes
checking alignment of int8_t... 1
checking size of uint8_t... 1
checking for uint8_t... yes
checking alignment of uint8_t... 1
checking size of int16_t... 2
checking for int16_t... yes
checking alignment of int16_t... 2
checking size of uint16_t... 2
checking for uint16_t... yes
checking alignment of uint16_t... 2
checking size of int32_t... 4
checking for int32_t... yes
checking alignment of int32_t... 4
checking size of uint32_t... 4
checking for uint32_t... yes
checking alignment of uint32_t... 4
checking size of int64_t... 8
checking for int64_t... yes
checking alignment of int64_t... 8
checking size of uint64_t... 8
checking for uint64_t... yes
checking alignment of uint64_t... 8
checking whether byte ordering is bigendian... no
checking for WinExec... no
checking for GetModuleFileName... no
checking for getclock... no
checking for getrusage... yes
checking for gettimeofday... yes
checking for setitimer... yes
checking for siginterrupt... yes
checking for sysconf... yes
checking for times... yes
checking for ctime_r... yes
checking for sched_setaffinity... no
checking for sched_getaffinity... no
checking for setlocale... yes
checking for uselocale... yes
checking whether ctime_r is declared... yes
checking whether program_invocation_short_name is declared... yes
checking for closedir in -lmingwex... no
checking for atan in -lm... yes
checking for dlopen in -ldl... yes
checking for dlopen in -ldl... (cached) yes
checking for dlinfo... no
checking for size_t... yes
checking for working alloca.h... yes
checking for alloca... yes
checking for pid_t... yes
checking for fork... yes
checking for vfork... yes
checking for pthread_condattr_setclock... yes
checking for working fork... cross
configure: WARNING: result yes guessed because of cross compilation
checking for working vfork... (cached) yes
checking for an ANSI C-conforming const... yes
checking whether byte ordering is bigendian... (cached) no
checking whether float word order is big endian... no
checking for nlist in -lelf... no
checking leading underscore in symbol names... no
checking whether __attribute__((visibility("hidden"))) is supported... yes
checking whether __attribute__((musttail)) is supported... no
checking for clock_gettime in -lrt... yes
checking for clock_gettime in -lrt... (cached) yes
checking for clock_gettime... yes
checking for timer_settime... no
checking for timer_create... no
checking for printf$LDBLStub... no
checking whether -lpthread is needed for pthreads... checking for pthread_create... yes
no
checking for pthread_np.h... no
checking for pthread_setname_np in -lpthread... no
checking for pthread_setname_np (Darwin)... no
checking for pthread_setname_np (glibc)... no
checking for pthread_setname_np (NetBSD)... no
checking for pthread_set_name_np... no
checking for sys/eventfd.h... no
checking for eventfd... no
checking for getpid... yes
checking for getuid... yes
checking for raise... yes
checking for __thread support... yes
checking whether to use libffi for adjustors... yes
checking for numa.h... no
checking for numaif.h... no
configure: creating ./config.status
config.status: creating mk/system-cxx-std-lib-1.0.conf
config.status: creating mk/project.mk
config.status: creating hadrian/cfg/system.config
config.status: creating hadrian/ghci-cabal
config.status: creating hadrian/ghci-multi-cabal
config.status: creating hadrian/ghci-stack
config.status: creating docs/users_guide/ghc_config.py
config.status: creating distrib/configure.ac
config.status: creating mk/config.h
config.status: creating compiler/ghc-llvm-version.h

----------------------------------------------------------------------
Configure completed successfully.

   Building GHC version  : 9.7.20221224
          Git commit id  : a5bd0eb8dd1d03c54e1b0b476ebbc4cc886d6f19

   Build platform        : x86_64-apple-darwin
   Host platform         : x86_64-apple-darwin
   Target platform       : js-unknown-ghcjs

   Bootstrapping using   : /nix/store/1wghym7hnl9iv21gswi29d0rdx416yzy-ghc-binary-9.2.4/bin/ghc
      which is version   : 9.2.4
      with threaded RTS? : YES

   Using (for bootstrapping) : clang
   Using clang               : /nix/store/smvbxf3ksn64l8p1msbkj3namqyq9x81-emscripten-3.1.24/bin/emcc
      which is version       : 14.0.6
      linker options         : 
   Building a cross compiler : YES
   Unregisterised            : NO
   TablesNextToCode          : YES
   Build GMP in tree         : NO
   hs-cpp       : /nix/store/smvbxf3ksn64l8p1msbkj3namqyq9x81-emscripten-3.1.24/bin/emcc
   hs-cpp-flags : -E -undef -traditional -Wno-invalid-pp-token -Wno-unicode -Wno-trigraphs
   ar           : /nix/store/smvbxf3ksn64l8p1msbkj3namqyq9x81-emscripten-3.1.24/bin/emar
   ld           : /nix/store/smvbxf3ksn64l8p1msbkj3namqyq9x81-emscripten-3.1.24/bin/emcc
   nm           : /nix/store/jlwckdfsra6jb43sj3nd5ai02nbpkpar-emscripten-llvm-3.1.24/bin/llvm-nm
   objdump      : 
   ranlib       : /nix/store/smvbxf3ksn64l8p1msbkj3namqyq9x81-emscripten-3.1.24/bin/emranlib
   otool        : otool
   install_name_tool : install_name_tool
   windres      : 
   dllwrap      : 
   genlib       : 
   Happy        : /nix/store/2288c6fnng386ahhgd00xhbqbaw5q1km-happy-1.20.1.1/bin/happy (1.20.1.1)
   Alex         : /nix/store/ywvkm1dbxxzvv74agqcswkl157m5a0fg-alex-3.2.7.1/bin/alex (3.2.7.1)
   sphinx-build : 
   xelatex      : 
   makeinfo     : 
   git          : 
   cabal-install : 

   Using LLVM tools
      clang : clang
      llc   : llc
      opt   : opt
   HsColour : /nix/store/zpkx1crx7qbyx3vh7wrbwzxjhp286nkc-hscolour-1.24.4/bin/HsColour

   Tools to build Sphinx HTML documentation available: NO
   Tools to build Sphinx PDF documentation available: NO
   Tools to build Sphinx INFO documentation available: NO
----------------------------------------------------------------------

For a standard build of GHC (fully optimised with profiling), type (g)make.

To make changes to the default build configuration, copy the file
mk/build.mk.sample to mk/build.mk, and edit the settings in there.

For more information on how to configure your GHC build, see
   https://gitlab.haskell.org/ghc/ghc/wikis/building

configurePhase completed in 4 minutes 53 seconds
building
hadrianFlags: --flavour=release+split_sections --bignum=native --docs=no-sphinx -j2
0;Starting...# cabal-read (for OracleQ (PackageDataKey (Package {pkgType = Library, pkgName = "binary", pkgPath = "libraries/binary"})))
# cabal-read (for OracleQ (PackageDataKey (Package {pkgType = Library, pkgName = "bytestring", pkgPath = "libraries/bytestring"})))
# cabal-read (for OracleQ (PackageDataKey (Package {pkgType = Library, pkgName = "Cabal-syntax", pkgPath = "libraries/Cabal/Cabal-syntax"})))
# cabal-read (for OracleQ (PackageDataKey (Package {pkgType = Library, pkgName = "Cabal", pkgPath = "libraries/Cabal/Cabal"})))
| Successfully generated compiler/ghc.cabal from its template
# cabal-read (for OracleQ (PackageDataKey (Package {pkgType = Library, pkgName = "ghc", pkgPath = "compiler"})))
# cabal-read (for OracleQ (PackageDataKey (Package {pkgType = Library, pkgName = "containers", pkgPath = "libraries/containers/containers"})))
# cabal-read (for OracleQ (PackageDataKey (Package {pkgType = Library, pkgName = "directory", pkgPath = "libraries/directory"})))
# cabal-read (for OracleQ (PackageDataKey (Package {pkgType = Library, pkgName = "process", pkgPath = "libraries/process"})))
# cabal-read (for OracleQ (PackageDataKey (Package {pkgType = Library, pkgName = "exceptions", pkgPath = "libraries/exceptions"})))
# cabal-read (for OracleQ (PackageDataKey (Package {pkgType = Library, pkgName = "filepath", pkgPath = "libraries/filepath"})))
| Successfully generated libraries/ghc-boot/ghc-boot.cabal from its template
# cabal-read (for OracleQ (PackageDataKey (Package {pkgType = Library, pkgName = "ghc-boot", pkgPath = "libraries/ghc-boot"})))
| Successfully generated libraries/ghc-boot-th/ghc-boot-th.cabal from its template
# cabal-read (for OracleQ (PackageDataKey (Package {pkgType = Library, pkgName = "ghc-boot-th", pkgPath = "libraries/ghc-boot-th"})))
| Successfully generated libraries/ghc-heap/ghc-heap.cabal from its template
# cabal-read (for OracleQ (PackageDataKey (Package {pkgType = Library, pkgName = "ghc-heap", pkgPath = "libraries/ghc-heap"})))
| Successfully generated libraries/ghci/ghci.cabal from its template
# cabal-read (for OracleQ (PackageDataKey (Package {pkgType = Library, pkgName = "ghci", pkgPath = "libraries/ghci"})))
# cabal-read (for OracleQ (PackageDataKey (Package {pkgType = Library, pkgName = "hpc", pkgPath = "libraries/hpc"})))
# cabal-read (for OracleQ (PackageDataKey (Package {pkgType = Library, pkgName = "mtl", pkgPath = "libraries/mtl"})))
# cabal-read (for OracleQ (PackageDataKey (Package {pkgType = Library, pkgName = "parsec", pkgPath = "libraries/parsec"})))
# cabal-read (for OracleQ (PackageDataKey (Package {pkgType = Library, pkgName = "time", pkgPath = "libraries/time"})))
| Successfully generated libraries/template-haskell/template-haskell.cabal from its template
# cabal-read (for OracleQ (PackageDataKey (Package {pkgType = Library, pkgName = "template-haskell", pkgPath = "libraries/template-haskell"})))
# cabal-read (for OracleQ (PackageDataKey (Package {pkgType = Library, pkgName = "text", pkgPath = "libraries/text"})))
# cabal-read (for OracleQ (PackageDataKey (Package {pkgType = Library, pkgName = "transformers", pkgPath = "libraries/transformers"})))
# cabal-read (for OracleQ (PackageDataKey (Package {pkgType = Library, pkgName = "unix", pkgPath = "libraries/unix"})))
# cabal-read (for OracleQ (PackageDataKey (Package {pkgType = Library, pkgName = "array", pkgPath = "libraries/array"})))
# cabal-read (for OracleQ (PackageDataKey (Package {pkgType = Library, pkgName = "base", pkgPath = "libraries/base"})))
# cabal-read (for OracleQ (PackageDataKey (Package {pkgType = Library, pkgName = "deepseq", pkgPath = "libraries/deepseq"})))
# cabal-read (for OracleQ (PackageDataKey (Package {pkgType = Library, pkgName = "ghc-bignum", pkgPath = "libraries/ghc-bignum"})))
# cabal-read (for OracleQ (PackageDataKey (Package {pkgType = Library, pkgName = "ghc-compact", pkgPath = "libraries/ghc-compact"})))
# cabal-read (for OracleQ (PackageDataKey (Package {pkgType = Library, pkgName = "ghc-prim", pkgPath = "libraries/ghc-prim"})))
# cabal-read (for OracleQ (PackageDataKey (Package {pkgType = Library, pkgName = "haskeline", pkgPath = "libraries/haskeline"})))
# cabal-read (for OracleQ (PackageDataKey (Package {pkgType = Library, pkgName = "integer-gmp", pkgPath = "libraries/integer-gmp"})))
# cabal-read (for OracleQ (PackageDataKey (Package {pkgType = Library, pkgName = "pretty", pkgPath = "libraries/pretty"})))
| Successfully generated rts/rts.cabal from its template
# cabal-read (for OracleQ (PackageDataKey (Package {pkgType = Library, pkgName = "rts", pkgPath = "rts"})))
# cabal-read (for OracleQ (PackageDataKey (Package {pkgType = Library, pkgName = "stm", pkgPath = "libraries/stm"})))
# cabal-read (for OracleQ (PackageDataKey (Package {pkgType = Library, pkgName = "xhtml", pkgPath = "libraries/xhtml"})))
| Configure package 'binary'
| Configure package 'stm'
# cabal-read (for OracleQ (PackageDataKey (Package {pkgType = Program, pkgName = "hp2ps", pkgPath = "utils/hp2ps"})))
| Copy file: driver/ghci-usage.txt => _build/stage1/lib/ghci-usage.txt
| Configure package 'deepseq'
| Configure package 'filepath'
| Copy file: llvm-targets => _build/stage1/lib/llvm-targets
| Copy file: llvm-passes => _build/stage1/lib/llvm-passes
| Configure package 'ghc-prim'
| Configure package 'template-haskell'
| Configure package 'xhtml'
| Configure package 'pretty'
| Configure package 'base'
| Configure package 'text'
| Configure package 'time'
| Configure package 'ghc-bignum'
| Copy file: utils/hsc2hs/data/template-hsc.h => _build/stage1/lib/template-hsc.h
| Configure package 'mtl'
| Configure package 'transformers'
| Configure package 'array'
# cabal-read (for OracleQ (PackageDataKey (Package {pkgType = Program, pkgName = "hsc2hs", pkgPath = "utils/hsc2hs"})))
| Configure package 'ghc-boot'
| Configure package 'directory'
| Configure package 'bytestring'
| Configure package 'hp2ps'
| Configure package 'Cabal'
| Configure package 'containers'
| Configure package 'haskeline'
| Configure package 'ghc-boot-th'
| Configure package 'process'
| Copy file: driver/ghc-usage.txt => _build/stage1/lib/ghc-usage.txt
| Successfully generated utils/ghc-pkg/ghc-pkg.cabal from its template
# cabal-read (for OracleQ (PackageDataKey (Package {pkgType = Program, pkgName = "ghc-pkg", pkgPath = "utils/ghc-pkg"})))
| Configure package 'parsec'
| Configure package 'unix'
| Configure package 'hpc'
| Successfully generated ghc/ghc-bin.cabal from its template
# cabal-read (for OracleQ (PackageDataKey (Package {pkgType = Program, pkgName = "ghc-bin", pkgPath = "ghc"})))
| Configure package 'integer-gmp'
| Configure package 'ghc-heap'
| Configure package 'exceptions'
| Copy file: mk/system-cxx-std-lib-1.0.conf => _build/stage1/lib/package.conf.d/system-cxx-std-lib-1.0.conf
| Configure package 'ghci'
| Configure package 'Cabal-syntax'
| Configure package 'ghc-compact'
# cabal-read (for OracleQ (PackageDataKey (Package {pkgType = Program, pkgName = "unlit", pkgPath = "utils/unlit"})))
| Configure package 'rts'
| Configure package 'unlit'
| Copy file: driver/ghci-usage.txt => _build/stage0/lib/ghci-usage.txt
| Run GhcPkg Recache (Stage0 InTreeLibs): none => none
| Configure package 'time'
| Configure package 'process'
| Configure package 'transformers'
| Configure package 'Cabal'
| Configure package 'text'
| Configure package 'template-haskell'
| Configure package 'binary'
| Configure package 'mtl'
| Configure package 'Cabal-syntax'
| Configure package 'ghc-boot-th'
| Configure package 'unix'
| Configure package 'directory'
| Configure package 'unlit'
| Run GhcPkg Recache (Stage0 GlobalLibs): none => none
| Configure package 'filepath'
| Configure package 'exceptions'
| Configure package 'containers'
| Copy file: driver/ghc-usage.txt => _build/stage0/lib/ghc-usage.txt
| Configure package 'ghc-heap'
| Copy file: llvm-targets => _build/stage0/lib/llvm-targets
| Copy file: mk/system-cxx-std-lib-1.0.conf => _build/stage0/lib/package.conf.d/system-cxx-std-lib-1.0.conf
| Copy file: llvm-passes => _build/stage0/lib/llvm-passes
| Configure package 'ghci'
| Configure package 'hpc'
| Configure package 'ghc-boot'
| Configure package 'parsec'
| Configure package 'bytestring'
| Successfully generated _build/stage0/lib/settings.
| Successfully generated _build/stage1/lib/settings.
| Configure package 'ghc'
| Configure package 'ghc'
# cabal-configure (for _build/stage0/libraries/transformers/setup-config)
# cabal-configure (for _build/stage0/utils/hp2ps/setup-config)
| Run Cc (FindCDependencies CDep) (Stage0 InTreeLibs): utils/hp2ps/Axes.c => _build/stage0/utils/hp2ps/build/c/Axes.o.d
# cabal-autogen (for _build/stage0/libraries/transformers/build/autogen/cabal_macros.h)
# cabal-configure (for _build/stage0/libraries/time/setup-config)
| Run Cc (FindCDependencies CDep) (Stage0 InTreeLibs): utils/hp2ps/PsFile.c => _build/stage0/utils/hp2ps/build/c/PsFile.o.d
0;Running for 5s [257/622], predicted 8s (41%)| Run Cc (FindCDependencies CDep) (Stage0 InTreeLibs): utils/hp2ps/Shade.c => _build/stage0/utils/hp2ps/build/c/Shade.o.d
| Run Cc (FindCDependencies CDep) (Stage0 InTreeLibs): utils/hp2ps/TopTwenty.c => _build/stage0/utils/hp2ps/build/c/TopTwenty.o.d
| Run Cc (FindCDependencies CDep) (Stage0 InTreeLibs): utils/hp2ps/Utilities.c => _build/stage0/utils/hp2ps/build/c/Utilities.o.d
| Run Cc (FindCDependencies CDep) (Stage0 InTreeLibs): utils/hp2ps/Scale.c => _build/stage0/utils/hp2ps/build/c/Scale.o.d
| Run Cc (FindCDependencies CDep) (Stage0 InTreeLibs): utils/hp2ps/Marks.c => _build/stage0/utils/hp2ps/build/c/Marks.o.d
# cabal-autogen (for _build/stage0/utils/hp2ps/build/hp2ps/autogen/cabal_macros.h)
| Run Cc (FindCDependencies CDep) (Stage0 InTreeLibs): utils/hp2ps/Key.c => _build/stage0/utils/hp2ps/build/c/Key.o.d
| Run Cc (FindCDependencies CDep) (Stage0 InTreeLibs): utils/hp2ps/AuxFile.c => _build/stage0/utils/hp2ps/build/c/AuxFile.o.d
| Run GhcPkg Dependencies (Stage0 InTreeLibs): base
| Run GhcPkg Dependencies (Stage0 InTreeLibs): ghc-prim
| Run GhcPkg Dependencies (Stage0 InTreeLibs): ghc-bignum
| Run Cc (FindCDependencies CDep) (Stage0 InTreeLibs): utils/hp2ps/Reorder.c => _build/stage0/utils/hp2ps/build/c/Reorder.o.d
# cabal-configure (for _build/stage0/utils/unlit/setup-config)
| Run Cc (FindCDependencies CDep) (Stage0 InTreeLibs): utils/unlit/unlit.c => _build/stage0/utils/unlit/build/c/unlit.o.d
# cabal-autogen (for _build/stage0/utils/unlit/build/unlit/autogen/cabal_macros.h)
| Run Cc (FindCDependencies CDep) (Stage0 InTreeLibs): utils/unlit/fs.c => _build/stage0/utils/unlit/build/c/fs.o.d
| Run Cc (FindCDependencies CDep) (Stage0 InTreeLibs): utils/hp2ps/Main.c => _build/stage0/utils/hp2ps/build/c/Main.o.d
# cabal-configure (for _build/stage0/libraries/ghc-boot-th/setup-config)
# cabal-autogen (for _build/stage0/libraries/ghc-boot-th/build/autogen/cabal_macros.h)
| Run Cc (FindCDependencies CDep) (Stage0 InTreeLibs): utils/hp2ps/AreaBelow.c => _build/stage0/utils/hp2ps/build/c/AreaBelow.o.d
| Run Ghc CompileCWithGhc (Stage0 InTreeLibs): utils/unlit/fs.c => _build/stage0/utils/unlit/build/c/fs.o
0;Running for 10s [309/676], predicted 18s (38%)| Run Ghc CompileCWithGhc (Stage0 InTreeLibs): utils/unlit/unlit.c => _build/stage0/utils/unlit/build/c/unlit.o
| Run GhcPkg Recache (Stage0 InTreeLibs): none => none
| Run Ghc LinkHs (Stage0 InTreeLibs): _build/stage0/utils/unlit/build/c/fs.o (and 1 more) => _build/stage0/bin/js-unknown-ghcjs-unlit
/---------------------------------------------------------\
| Successfully built program 'unlit' (Stage0 InTreeLibs). |
| Executable: _build/stage0/bin/js-unknown-ghcjs-unlit    |
| Program synopsis: Literate program filter.              |
\---------------------------------------------------------/
| Copy file: _build/stage0/bin/js-unknown-ghcjs-unlit => _build/stage1/lib/bin/js-unknown-ghcjs-unlit
| Run Ghc CompileCWithGhc (Stage0 InTreeLibs): utils/hp2ps/Key.c => _build/stage0/utils/hp2ps/build/c/Key.o
| Run Ghc CompileCWithGhc (Stage0 InTreeLibs): utils/hp2ps/Marks.c => _build/stage0/utils/hp2ps/build/c/Marks.o
# cabal-configure (for _build/stageBoot/utils/unlit/setup-config)
| Run Ghc CompileCWithGhc (Stage0 InTreeLibs): utils/hp2ps/PsFile.c => _build/stage0/utils/hp2ps/build/c/PsFile.o
# cabal-autogen (for _build/stage0/libraries/time/build/autogen/cabal_macros.h)
| Run GhcPkg Dependencies (Stage0 InTreeLibs): deepseq
| Run GhcPkg Dependencies (Stage0 InTreeLibs): array
| Copy file: utils/hsc2hs/data/template-hsc.h => _build/stageBoot/lib/template-hsc.h
| Configure package 'hsc2hs'
# cabal-configure (for _build/stageBoot/utils/hsc2hs/setup-config)
| Copy file: utils/hsc2hs/data/template-hsc.h => _build/stage0/lib/template-hsc.h
| Run GhcPkg Dependencies (Stage0 InTreeLibs): deepseq
| Run GhcPkg Dependencies (Stage0 InTreeLibs): array
| Run Cc (FindCDependencies CDep) (Stage0 InTreeLibs): utils/hp2ps/HpFile.c => _build/stage0/utils/hp2ps/build/c/HpFile.o.d
| Run Cc (FindCDependencies CDep) (Stage0 InTreeLibs): utils/hp2ps/Curves.c => _build/stage0/utils/hp2ps/build/c/Curves.o.d
| Run Ghc CompileCWithGhc (Stage0 InTreeLibs): utils/hp2ps/Curves.c => _build/stage0/utils/hp2ps/build/c/Curves.o
0;Running for 15s [416/914], predicted 32s (31%)| Run Cc (FindCDependencies CDep) (Stage0 InTreeLibs): utils/hp2ps/Error.c => _build/stage0/utils/hp2ps/build/c/Error.o.d
| Run Cc (FindCDependencies CDep) (Stage0 InTreeLibs): utils/hp2ps/Dimensions.c => _build/stage0/utils/hp2ps/build/c/Dimensions.o.d
| Run Ghc CompileCWithGhc (Stage0 InTreeLibs): utils/hp2ps/Dimensions.c => _build/stage0/utils/hp2ps/build/c/Dimensions.o
| Run Ghc CompileCWithGhc (Stage0 InTreeLibs): utils/hp2ps/Axes.c => _build/stage0/utils/hp2ps/build/c/Axes.o
# cabal-autogen (for _build/stageBoot/utils/hsc2hs/build/hsc2hs/autogen/cabal_macros.h)
| Run Cc (FindCDependencies CDep) (Stage0 GlobalLibs): utils/hsc2hs/cbits/utils.c => _build/stageBoot/utils/hsc2hs/build/c/cbits/utils.o.d
| Run Ghc CompileCWithGhc (Stage0 GlobalLibs): utils/hsc2hs/cbits/utils.c => _build/stageBoot/utils/hsc2hs/build/c/cbits/utils.o
| Run Ghc CompileCWithGhc (Stage0 InTreeLibs): utils/hp2ps/AuxFile.c => _build/stage0/utils/hp2ps/build/c/AuxFile.o
| Run Ghc CompileCWithGhc (Stage0 InTreeLibs): utils/hp2ps/HpFile.c => _build/stage0/utils/hp2ps/build/c/HpFile.o
| Run Ghc CompileCWithGhc (Stage0 InTreeLibs): utils/hp2ps/Error.c => _build/stage0/utils/hp2ps/build/c/Error.o
| Run Ghc CompileCWithGhc (Stage0 InTreeLibs): utils/hp2ps/Shade.c => _build/stage0/utils/hp2ps/build/c/Shade.o
| Run Ghc CompileCWithGhc (Stage0 InTreeLibs): utils/hp2ps/TopTwenty.c => _build/stage0/utils/hp2ps/build/c/TopTwenty.o
| Run Ghc CompileCWithGhc (Stage0 InTreeLibs): utils/hp2ps/Main.c => _build/stage0/utils/hp2ps/build/c/Main.o
| Run Cc (FindCDependencies CDep) (Stage0 InTreeLibs): utils/hp2ps/TraceElement.c => _build/stage0/utils/hp2ps/build/c/TraceElement.o.d
| Run Ghc CompileCWithGhc (Stage0 InTreeLibs): utils/hp2ps/Utilities.c => _build/stage0/utils/hp2ps/build/c/Utilities.o
| Run Ghc CompileCWithGhc (Stage0 InTreeLibs): utils/hp2ps/TraceElement.c => _build/stage0/utils/hp2ps/build/c/TraceElement.o
| Run Ghc FindHsDependencies (Stage0 InTreeLibs): libraries/ghc-boot-th/GHC/ForeignSrcLang/Type.hs (and 2 more) => _build/stage0/libraries/ghc-boot-th/.dependencies.mk
| Run Ghc CompileCWithGhc (Stage0 InTreeLibs): utils/hp2ps/Reorder.c => _build/stage0/utils/hp2ps/build/c/Reorder.o
| Remove file _build/stage0/libraries/ghc-boot-th/.dependencies.mk.bak
| Run Ghc CompileHs (Stage0 InTreeLibs): libraries/ghc-boot-th/GHC/Lexeme.hs => _build/stage0/libraries/ghc-boot-th/build/GHC/Lexeme.o
| Run Ghc CompileHs (Stage0 InTreeLibs): libraries/ghc-boot-th/GHC/LanguageExtensions/Type.hs => _build/stage0/libraries/ghc-boot-th/build/GHC/LanguageExtensions/Type.o

on the commandline: warning:
    -split-sections is not useful on this platform since it always uses subsections via symbols. Ignoring.
| Run Ghc CompileHs (Stage0 InTreeLibs): libraries/ghc-boot-th/GHC/ForeignSrcLang/Type.hs => _build/stage0/libraries/ghc-boot-th/build/GHC/ForeignSrcLang/Type.o

on the commandline: warning:
    -split-sections is not useful on this platform since it always uses subsections via symbols. Ignoring.
| Run GhcPkg Dependencies (Stage0 InTreeLibs): base
| Run GhcPkg Dependencies (Stage0 InTreeLibs): rts
| Run GhcPkg Unregister (Stage0 InTreeLibs): rts => none
| Run GhcPkg Dependencies (Stage0 InTreeLibs): ghc-prim
| Run GhcPkg Dependencies (Stage0 InTreeLibs): ghc-bignum
0;Running for 20s [512/1043], predicted 32s (38%)| Run Ghc CompileCWithGhc (Stage0 InTreeLibs): utils/hp2ps/Scale.c => _build/stage0/utils/hp2ps/build/c/Scale.o
| Run Cc (FindCDependencies CDep) (Stage0 GlobalLibs): utils/unlit/fs.c => _build/stageBoot/utils/unlit/build/c/fs.o.d
# cabal-autogen (for _build/stageBoot/utils/unlit/build/unlit/autogen/cabal_macros.h)
| Run Ghc CompileCWithGhc (Stage0 GlobalLibs): utils/unlit/fs.c => _build/stageBoot/utils/unlit/build/c/fs.o

on the commandline: warning:
    -split-sections is not useful on this platform since it always uses subsections via symbols. Ignoring.
| Remove file _build/stage0/libraries/ghc-boot-th/build/libHSghc-boot-th-9.7.a
| Run Ar Pack (Stage0 InTreeLibs): _build/stage0/libraries/ghc-boot-th/build/GHC/LanguageExtensions/Type.o (and 2 more) => _build/stage0/libraries/ghc-boot-th/build/libHSghc-boot-th-9.7.a
ar: creating archive _build/stage0/libraries/ghc-boot-th/build/libHSghc-boot-th-9.7.a
ar: @/private/tmp/nix-build-js-unknown-ghcjs-ghc-native-bignum-9.7.20221224.drv-0/extra-file-80564711253-9870-70: No such file or directory
0;Finished in 20.84sDevelopment.Shake.cmd, system command failed
Command line: ar q _build/stage0/libraries/ghc-boot-th/build/libHSghc-boot-th-9.7.a @/private/tmp/nix-build-js-unknown-ghcjs-ghc-native-bignum-9.7.20221224.drv-0/extra-file-80564711253-9870-70
Exit code: 1
Stderr:
ar: creating archive _build/stage0/libraries/ghc-boot-th/build/libHSghc-boot-th-9.7.a
ar: @/private/tmp/nix-build-js-unknown-ghcjs-ghc-native-bignum-9.7.20221224.drv-0/extra-file-80564711253-9870-70: No such file or directory

Build failed.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/217127
