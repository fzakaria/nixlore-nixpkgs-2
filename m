From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] haskellPackages: update hackage and stackage
Date: Sat, 07 Aug 2021 16:06:42 +0000
Message-ID: <133020.c894673269@nixpkgs.nixlore.dev>
In-Reply-To: <133020@nixpkgs.nixlore.dev>
References: <133020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133020#issuecomment-894673269
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133020` at 74705f1a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  15 packages failed to build:

- cabal-install <https://gist.github.com/b2fb0b0a163f66b49d357c9745eaf78b>
- haskell-ci <https://gist.github.com/374480ea8daefe2529a226be0c4e8e9d>
- haskellPackages.align-audio <https://gist.github.com/6d48550bf4cadcd30ca4d7a35c4149dd>
- haskellPackages.archive-libarchive <https://gist.github.com/62526161e01e035eaadee125add809b0>
- haskellPackages.cabal-install <https://gist.github.com/e860ff8bcd8313fc86549e3dd89e5594>
- haskellPackages.cabal-install-parsers <https://gist.github.com/00e422374ca567d64964956413c68770>
- haskellPackages.chs-cabal <https://gist.github.com/f775a726ab7fd28eddaa57c3a312ef62>
- haskellPackages.comfort-array-shape <https://gist.github.com/107839e91ab58dd7a24578d05463a4fb>
- haskellPackages.comfort-fftw <https://gist.github.com/cfbe0042b405a121eeeefa0f9769c14c>
- haskellPackages.cpkg <https://gist.github.com/25e50b238344bbf037fc75b84644a741>
- haskellPackages.ghcup <https://gist.github.com/74a676063ad960dccff75ad095b949b3>
- haskellPackages.haskell-ci <https://gist.github.com/2d6ccaf6869973121e47366ed632a8d9>
- haskellPackages.hscim <https://gist.github.com/b892f932f324dcc5533e6a727f479fef>
- haskellPackages.libarchive <https://gist.github.com/ca0b76c47cec1ff2e74a00b54ee089e5>
- haskellPackages.prune-juice <https://gist.github.com/420e5b81fd9a0ca7c072a51811c6ae03>

  4 packages skipped due to time constraints:

- haskellPackages.ormolu
- haskellPackages.stack
- haskellPackages.vessel
- tests.haskell.shellFor

  66 packages built successfully:

- all-cabal-hashes
- haskell-language-server
- haskellPackages.Jikka
- haskellPackages.aeson-with
- haskellPackages.aws-lambda-haskell-runtime
- haskellPackages.aws-lambda-haskell-runtime-wai
- haskellPackages.bnb-staking-csvs
- haskellPackages.cas-hashable
- haskellPackages.cas-hashable-s3
- haskellPackages.cas-store
- haskellPackages.commander-cli
- haskellPackages.commandert
- haskellPackages.composite-dhall
- haskellPackages.fourmolu
- haskellPackages.genvalidity-sydtest
- haskellPackages.genvalidity-sydtest-aeson
- haskellPackages.genvalidity-sydtest-hashable
- haskellPackages.genvalidity-sydtest-lens
- haskellPackages.genvalidity-sydtest-persistent
- haskellPackages.genvalidity-typed-uuid
- haskellPackages.gotyno-hs
- haskellPackages.haskell-language-server
- haskellPackages.hindent
- haskellPackages.hinit
- haskellPackages.hls-fourmolu-plugin
- haskellPackages.hls-ormolu-plugin
- haskellPackages.hpc-lcov
- haskellPackages.http-download
- haskellPackages.nix-linter
- haskellPackages.nvim-hs
- haskellPackages.nvim-hs-contrib
- haskellPackages.nvim-hs-ghcid
- haskellPackages.pandora
- haskellPackages.pantry
- haskellPackages.path-io
- haskellPackages.phonetic-languages-rhythmicity
- haskellPackages.phonetic-languages-simplified-examples-array
- haskellPackages.phonetic-languages-simplified-generalized-examples-array
- haskellPackages.phonetic-languages-simplified-generalized-properties-array
- haskellPackages.phonetic-languages-simplified-properties-array
- haskellPackages.safe-coloured-text-gen
- haskellPackages.safe-coloured-text-layout
- haskellPackages.safe-coloured-text-layout-gen
- haskellPackages.shake-ats
- haskellPackages.shake-cabal
- haskellPackages.shake-plus
- haskellPackages.shake-plus-extended
- haskellPackages.solana-staking-csvs
- haskellPackages.split-record
- haskellPackages.stm-actor
- haskellPackages.summer
- haskellPackages.synthesizer-core
- haskellPackages.synthesizer-dimensional
- haskellPackages.synthesizer-filter
- haskellPackages.synthesizer-midi
- haskellPackages.taskell
- haskellPackages.token-limiter-concurrent
- haskellPackages.tophat
- haskellPackages.typed-uuid
- haskellPackages.yamlparse-applicative
- haskellPackages.zip
- hinit
- nix-linter
- ormolu
- stack
- taskell

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/haskell-modules/generic-builder.nix:663:3:
```
    |
663 |   meta = { inherit homepage license platforms; }
    |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
