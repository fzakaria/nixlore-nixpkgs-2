From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages.ghc: 8.10.7 -> 9.0.2
Date: Tue, 22 Mar 2022 10:30:53 +0000
Message-ID: <160733.c1075000394@nixpkgs.nixlore.dev>
In-Reply-To: <160733@nixpkgs.nixlore.dev>
References: <160733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160733#issuecomment-1075000394
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## 7 days notice

Heads up everyone! This PR to update to ghc 9.0 in lockstep with Stackage LTS is slowly stabilizing. :partying_face:  A lot of people have already contributed fixes. Thanks everyone. :pray: 

I plan to merge this PR soon and **if you want a fix to be included please bring it in until the end of Tuesday 29th.**

There are of course still failing jobs, and some of them have maintainers. Please note that, while the Haskell core team tries to fix as many builds as possible (as witnessed by the commit log in this PR) we do not have the resources to fix all maintained packages, so we rely on the help of the maintainers and the wider community.

If you need help or more time to fix your packages please contact us in this issue or in [#haskell:nixos.org](https://matrix.to/#/#haskell:nixos.org) on matrix.

### [haskell-updates build report from hydra](https://hydra.nixos.org/jobset/nixpkgs/haskell-updates)
*evaluation [1750355](https://hydra.nixos.org/eval/1750355) of nixpkgs commit [cf3e30f](https://github.com/NixOS/nixpkgs/commits/cf3e30f70fa3b148fb1b91e192a645fc666f93db) as of 2022-03-22 06:18 UTC*

:yellow_circle: **Potential issues**
  * `maintained` jobset failed.

#### Build summary

 | Platform | Failed :x: | DependencyFailed :heavy_exclamation_mark: | TimedOut :hourglass::no_entry_sign: | Unfinished :hourglass_flowing_sand: | Success :heavy_check_mark: | 
 | --- | --- | --- | --- | --- | --- | 
 | [aarch64-linux :iphone:](https://hydra.nixos.org/eval/1750355?filter=.aarch64-linux) | 706 | 728 | 8 |  | 5846 | 
 | [x86_64-linux :penguin:](https://hydra.nixos.org/eval/1750355?filter=.x86_64-linux) | 694 | 723 | 1 | 18 | 5897 | 
#### Maintained packages with build failure
- [ ] [[:iphone::x:]](https://hydra.nixos.org/build/169750838) [[:penguin::x:]](https://hydra.nixos.org/build/169742795) [haskellPackages.arch-web](https://hydra.nixos.org/eval/1750355?filter=haskellPackages.arch-web) @berberman
- [ ] [[:iphone::x:]](https://hydra.nixos.org/build/170101168) [[:penguin::x:]](https://hydra.nixos.org/build/170100854) [haskellPackages.elm-export-persistent](https://hydra.nixos.org/eval/1750355?filter=haskellPackages.elm-export-persistent) @jb55
- [ ] [[:iphone::x:]](https://hydra.nixos.org/build/169731858) [[:penguin::x:]](https://hydra.nixos.org/build/169733518) [haskellPackages.graphql-parser](https://hydra.nixos.org/eval/1750355?filter=haskellPackages.graphql-parser) @Lassulus
- [ ] [[:iphone::x:]](https://hydra.nixos.org/build/169738033) [[:penguin::x:]](https://hydra.nixos.org/build/169747755) [haskellPackages.hasura-ekg-json](https://hydra.nixos.org/eval/1750355?filter=haskellPackages.hasura-ekg-json) @Lassulus
- [ ] [[:iphone::x:]](https://hydra.nixos.org/build/170100850) [[:penguin::x:]](https://hydra.nixos.org/build/170101397) [haskellPackages.hercules-ci-cnix-expr](https://hydra.nixos.org/eval/1750355?filter=haskellPackages.hercules-ci-cnix-expr) @roberth
- [ ] [[:iphone::x:]](https://hydra.nixos.org/build/169747848) [[:penguin::x:]](https://hydra.nixos.org/build/169745399) [jl](https://hydra.nixos.org/eval/1750355?filter=jl) @fgaz
- [ ] [[:iphone::x:]](https://hydra.nixos.org/build/170101250) [[:penguin::x:]](https://hydra.nixos.org/build/170100655) [haskellPackages.mattermost-api](https://hydra.nixos.org/eval/1750355?filter=haskellPackages.mattermost-api) @Kiwi
- [ ] [nix-linter](https://hydra.nixos.org/eval/1750355?filter=nix-linter) @marsam
  - [[:iphone::x:]](https://hydra.nixos.org/build/169731344) [[:penguin::x:]](https://hydra.nixos.org/build/169746143) [toplevel](https://hydra.nixos.org/eval/1750355?filter=nix-linter)
  - [[:iphone::x:]](https://hydra.nixos.org/build/169733230) [[:penguin::x:]](https://hydra.nixos.org/build/169736355) [haskellPackages](https://hydra.nixos.org/eval/1750355?filter=haskellPackages.nix-linter)
- [ ] [nvfetcher](https://hydra.nixos.org/eval/1750355?filter=nvfetcher) @berberman
  - [[:iphone::x:]](https://hydra.nixos.org/build/169748586) [[:penguin::x:]](https://hydra.nixos.org/build/169747889) [toplevel](https://hydra.nixos.org/eval/1750355?filter=nvfetcher)
  - [[:iphone::x:]](https://hydra.nixos.org/build/169747500) [[:penguin::x:]](https://hydra.nixos.org/build/169742540) [haskellPackages](https://hydra.nixos.org/eval/1750355?filter=haskellPackages.nvfetcher)
- [ ] [[:iphone::x:]](https://hydra.nixos.org/build/169734712) [[:penguin::x:]](https://hydra.nixos.org/build/170101111) [haskellPackages.orbits](https://hydra.nixos.org/eval/1750355?filter=haskellPackages.orbits) @expipiplus1
- [ ] [taffybar](https://hydra.nixos.org/eval/1750355?filter=taffybar) @rvl
  - [[:iphone::heavy_exclamation_mark:]](https://hydra.nixos.org/build/170101395) [[:penguin::heavy_exclamation_mark:]](https://hydra.nixos.org/build/170101308) [toplevel](https://hydra.nixos.org/eval/1750355?filter=taffybar)
  - [[:iphone::x:]](https://hydra.nixos.org/build/170100917) [[:penguin::x:]](https://hydra.nixos.org/build/170100962) [haskellPackages](https://hydra.nixos.org/eval/1750355?filter=haskellPackages.taffybar)
- [ ] [vaultenv](https://hydra.nixos.org/eval/1750355?filter=vaultenv) @lnl7 @manveru
  - [[:iphone::x:]](https://hydra.nixos.org/build/169750668) [[:penguin::x:]](https://hydra.nixos.org/build/169729132) [toplevel](https://hydra.nixos.org/eval/1750355?filter=vaultenv)
  - [[:iphone::x:]](https://hydra.nixos.org/build/169730222) [[:penguin::x:]](https://hydra.nixos.org/build/169737951) [haskellPackages](https://hydra.nixos.org/eval/1750355?filter=haskellPackages.vaultenv)
- [ ] [[:iphone::x:]](https://hydra.nixos.org/build/169738294) [[:penguin::x:]](https://hydra.nixos.org/build/169748636) [haskellPackages.yarn2nix](https://hydra.nixos.org/eval/1750355?filter=haskellPackages.yarn2nix) @sternenseemann
#### Maintained packages with failed dependency
- [ ] [[:iphone::heavy_exclamation_mark:]](https://hydra.nixos.org/build/170385658) [[:penguin::heavy_exclamation_mark:]](https://hydra.nixos.org/build/170385755) [haskellPackages.graphql-engine](https://hydra.nixos.org/eval/1750355?filter=haskellPackages.graphql-engine) @Lassulus
- [ ] [[:iphone::heavy_exclamation_mark:]](https://hydra.nixos.org/build/170385679) [[:penguin::heavy_exclamation_mark:]](https://hydra.nixos.org/build/170385631) [hasura-graphql-engine](https://hydra.nixos.org/eval/1750355?filter=hasura-graphql-engine) @Lassulus
- [ ] [[:iphone::heavy_exclamation_mark:]](https://hydra.nixos.org/build/170101053) [[:penguin::heavy_exclamation_mark:]](https://hydra.nixos.org/build/170100865) [hci](https://hydra.nixos.org/eval/1750355?filter=hci) @roberth
- [ ] [hercules-ci-agent](https://hydra.nixos.org/eval/1750355?filter=hercules-ci-agent) @roberth
  - [[:iphone::heavy_exclamation_mark:]](https://hydra.nixos.org/build/170101143) [[:penguin::heavy_exclamation_mark:]](https://hydra.nixos.org/build/170101379) [toplevel](https://hydra.nixos.org/eval/1750355?filter=hercules-ci-agent)
  - [[:iphone::heavy_exclamation_mark:]](https://hydra.nixos.org/build/170100940) [[:penguin::heavy_exclamation_mark:]](https://hydra.nixos.org/build/170101399) [haskellPackages](https://hydra.nixos.org/eval/1750355?filter=haskellPackages.hercules-ci-agent)
- [ ] [[:iphone::heavy_exclamation_mark:]](https://hydra.nixos.org/build/170101087) [[:penguin::heavy_exclamation_mark:]](https://hydra.nixos.org/build/170100740) [haskellPackages.hercules-ci-cli](https://hydra.nixos.org/eval/1750355?filter=haskellPackages.hercules-ci-cli) @roberth
- [ ] [[:iphone::heavy_exclamation_mark:]](https://hydra.nixos.org/build/169747103) [[:penguin::heavy_exclamation_mark:]](https://hydra.nixos.org/build/169743650) [hledger-check-fancyassertions](https://hydra.nixos.org/eval/1750355?filter=hledger-check-fancyassertions) @DamienCassou
- [ ] [lambdabot](https://hydra.nixos.org/eval/1750355?filter=lambdabot) @ncfavier
  - [[:iphone::heavy_exclamation_mark:]](https://hydra.nixos.org/build/169785928) [[:penguin::heavy_exclamation_mark:]](https://hydra.nixos.org/build/169785922) [toplevel](https://hydra.nixos.org/eval/1750355?filter=lambdabot)
  - [[:iphone::heavy_exclamation_mark:]](https://hydra.nixos.org/build/169785918) [[:penguin::heavy_exclamation_mark:]](https://hydra.nixos.org/build/169785934) [haskellPackages](https://hydra.nixos.org/eval/1750355?filter=haskellPackages.lambdabot)
- [ ] [[:penguin::heavy_exclamation_mark:]](https://hydra.nixos.org/build/170431316) [maintained](https://hydra.nixos.org/eval/1750355?filter=maintained) @cdepillabout @expipiplus1 @maralorn @sternenseemann
- [ ] [[:iphone::heavy_exclamation_mark:]](https://hydra.nixos.org/build/170101065) [[:penguin::heavy_exclamation_mark:]](https://hydra.nixos.org/build/170101200) [haskellPackages.mattermost-api-qc](https://hydra.nixos.org/eval/1750355?filter=haskellPackages.mattermost-api-qc) @Kiwi
- [ ] [[:iphone::heavy_exclamation_mark:]](https://hydra.nixos.org/build/169747406) [[:penguin::heavy_exclamation_mark:]](https://hydra.nixos.org/build/169729495) [haskellPackages.purenix](https://hydra.nixos.org/eval/1750355?filter=haskellPackages.purenix) @cdepillabout
- [ ] [spago](https://hydra.nixos.org/eval/1750355?filter=spago) @cdepillabout
  - [[:iphone::heavy_exclamation_mark:]](https://hydra.nixos.org/build/169743153) [[:penguin::heavy_exclamation_mark:]](https://hydra.nixos.org/build/169730093) [toplevel](https://hydra.nixos.org/eval/1750355?filter=spago)
  - [[:iphone::heavy_exclamation_mark:]](https://hydra.nixos.org/build/169738130) [[:penguin::heavy_exclamation_mark:]](https://hydra.nixos.org/build/169733436) [haskellPackages](https://hydra.nixos.org/eval/1750355?filter=haskellPackages.spago)
- [ ] [[:iphone::heavy_exclamation_mark:]](https://hydra.nixos.org/build/170100882) [[:penguin::heavy_exclamation_mark:]](https://hydra.nixos.org/build/170100858) [haskellPackages.ttn-client](https://hydra.nixos.org/eval/1750355?filter=haskellPackages.ttn-client) @sorki

*:arrow_heading_up:: The number of packages that depend (directly or indirectly) on this package (if any). If two numbers are shown the first (lower) number considers only packages which currently have enabled hydra jobs, i.e. are not marked broken. The second (higher) number considers all packages.*

*Report generated with [maintainers/scripts/haskell/hydra-report.hs](https://github.com/NixOS/nixpkgs/blob/haskell-updates/maintainers/scripts/haskell/hydra-report.sh)*
