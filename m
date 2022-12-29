From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] haskellPackages: update stackage and hackage
Date: Thu, 29 Dec 2022 17:53:11 +0000
Message-ID: <208126.c1367492418@nixpkgs.nixlore.dev>
In-Reply-To: <208126@nixpkgs.nixlore.dev>
References: <208126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208126#issuecomment-1367492418
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 208126` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- getoptions
- openvino
- python310Packages.openvino
- python39Packages.openvino

  52 packages failed to build:

- actionlint
- haskellPackages.ascii-caseless
- haskellPackages.ghcide
- haskellPackages.ghcide-bench
- haskellPackages.ghcide-test-utils
- haskellPackages.hls-alternate-number-format-plugin
- haskellPackages.hls-cabal-fmt-plugin
- haskellPackages.hls-cabal-plugin
- haskellPackages.hls-call-hierarchy-plugin
- haskellPackages.hls-change-type-signature-plugin
- haskellPackages.hls-class-plugin
- haskellPackages.hls-code-range-plugin
- haskellPackages.hls-eval-plugin
- haskellPackages.hls-explicit-fixity-plugin
- haskellPackages.hls-explicit-imports-plugin
- haskellPackages.hls-explicit-record-fields-plugin
- haskellPackages.hls-floskell-plugin
- haskellPackages.hls-gadt-plugin
- haskellPackages.hls-hlint-plugin
- haskellPackages.hls-module-name-plugin
- haskellPackages.hls-ormolu-plugin
- haskellPackages.hls-pragmas-plugin
- haskellPackages.hls-qualify-imported-names-plugin
- haskellPackages.hls-refactor-plugin
- haskellPackages.hls-refine-imports-plugin
- haskellPackages.hls-rename-plugin
- haskellPackages.hls-retrie-plugin
- haskellPackages.hls-stylish-haskell-plugin
- haskellPackages.hls-test-utils
- haskellPackages.incipit
- haskellPackages.jacinda
- haskellPackages.libgraph
- haskellPackages.pandoc-vimhl
- haskellPackages.paynow-zw
- haskellPackages.pinned-warnings
- haskellPackages.polysemy-chronos
- haskellPackages.polysemy-conc
- haskellPackages.polysemy-log
- haskellPackages.polysemy-log-di
- haskellPackages.polysemy-process
- haskellPackages.polysemy-resume
- haskellPackages.polysemy-test
- haskellPackages.polysemy-time
- haskellPackages.shake-futhark
- haskellPackages.sparse-linear-algebra
- haskellPackages.type-operators
- haskellPackages.union-find
- hledger-check-fancyassertions
- jacinda
- nix-info-tested
- passExtensions.pass-checkup
- shellcheck

  31 packages built:

- carp
- futhark
- git-brunch (haskellPackages.git-brunch)
- hadolint
- haskell.compiler.ghc94 (haskell.compiler.ghc944)
- haskell.compiler.native-bignum.ghc94 (haskell.compiler.native-bignum.ghc944)
- haskellPackages.ShellCheck
- haskellPackages.cassava-megaparsec
- haskellPackages.clerk
- haskellPackages.futhark
- haskellPackages.graphmod
- haskellPackages.hadolint
- haskellPackages.hie-compat
- haskellPackages.hiedb
- haskellPackages.hledger
- haskellPackages.hledger-interest
- haskellPackages.hledger-lib
- haskellPackages.hledger-stockquotes
- haskellPackages.hledger-ui
- haskellPackages.hledger-web
- haskellPackages.hls-graph
- haskellPackages.hls-plugin-api
- haskellPackages.iconv
- haskellPackages.incipit-base
- haskellPackages.incipit-core
- haskellPackages.monomer-hagrid
- hledger
- hledger-interest
- hledger-ui
- hledger-web
- ledger-autosync
