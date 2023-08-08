From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: default GHC 9.2 -> 9.4, Stackage 21 and hackage update
Date: Tue, 08 Aug 2023 22:57:44 +0000
Message-ID: <240387.c1670422192@nixpkgs.nixlore.dev>
In-Reply-To: <240387@nixpkgs.nixlore.dev>
References: <240387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240387#issuecomment-1670422192
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Last Call! We plan to merge this PR very soon. All packages which are broken at that point will be marked as broken. Please speak up if that is a problem for you!

This is the list of maintained broken packages from the last completed hydra evaluation (https://github.com/cdepillabout/nix-haskell-updates-status/tree/75d79e5a0fe2bd3a01595ba18cf8efede4549b89)

#### Maintained Linux packages with build failure
- [ ] [dhall-lsp-server](https://hydra.nixos.org/eval/1798340?filter=dhall-lsp-server) @Gabriella439
  - [[:iphone::x:]](https://hydra.nixos.org/build/229240685) [[:penguin::x:]](https://hydra.nixos.org/build/229237910) [toplevel](https://hydra.nixos.org/eval/1798340?filter=dhall-lsp-server)
  - [[:iphone::x:]](https://hydra.nixos.org/build/229218282) [[:penguin::x:]](https://hydra.nixos.org/build/229224969) [haskellPackages](https://hydra.nixos.org/eval/1798340?filter=haskellPackages.dhall-lsp-server)
- [ ] [[:iphone::x:]](https://hydra.nixos.org/build/229240146) [[:penguin::x:]](https://hydra.nixos.org/build/229221131) [haskellPackages.hasura-ekg-core](https://hydra.nixos.org/eval/1798340?filter=haskellPackages.hasura-ekg-core) @Lassulus
- [ ] [[:iphone::x:]](https://hydra.nixos.org/build/229238581) [[:penguin::x:]](https://hydra.nixos.org/build/229223966) [haskellPackages.irc-core](https://hydra.nixos.org/eval/1798340?filter=haskellPackages.irc-core) @Kiwi
- [x] [[:iphone::x:]](https://hydra.nixos.org/build/229237967) [[:penguin::x:]](https://hydra.nixos.org/build/229223681) [haskellPackages.monad-bayes](https://hydra.nixos.org/eval/1798340?filter=haskellPackages.monad-bayes) @turion
- [ ] [nvfetcher](https://hydra.nixos.org/eval/1798340?filter=nvfetcher) @berberman
  - [[:iphone::x:]](https://hydra.nixos.org/build/230309088) [[:penguin::x:]](https://hydra.nixos.org/build/230309097) [toplevel](https://hydra.nixos.org/eval/1798340?filter=nvfetcher)
  - [[:iphone::x:]](https://hydra.nixos.org/build/230309080) [[:penguin::x:]](https://hydra.nixos.org/build/230309096) [haskellPackages](https://hydra.nixos.org/eval/1798340?filter=haskellPackages.nvfetcher)
- [ ] [[:iphone::x:]](https://hydra.nixos.org/build/229314257) [[:penguin::x:]](https://hydra.nixos.org/build/229314247) [haskellPackages.patat](https://hydra.nixos.org/eval/1798340?filter=haskellPackages.patat) @dalpd
- [ ] [[:iphone::x:]](https://hydra.nixos.org/build/229236438) [[:penguin::x:]](https://hydra.nixos.org/build/229222526) [haskellPackages.releaser](https://hydra.nixos.org/eval/1798340?filter=haskellPackages.releaser) @maralorn
- [ ] [[:iphone::x:]](https://hydra.nixos.org/build/229222023) [[:penguin::x:]](https://hydra.nixos.org/build/229233592) [haskellPackages.shellify](https://hydra.nixos.org/eval/1798340?filter=haskellPackages.shellify) @danielrolls
- [ ] [[:iphone::x:]](https://hydra.nixos.org/build/230565053) [[:penguin::x:]](https://hydra.nixos.org/build/230565702) [haskellPackages.typed-spreadsheet](https://hydra.nixos.org/eval/1798340?filter=haskellPackages.typed-spreadsheet) @Gabriella439
- [ ] [weeder](https://hydra.nixos.org/eval/1798340?filter=weeder) @maralorn
  - [[:iphone::x:]](https://hydra.nixos.org/build/229227953) [[:penguin::x:]](https://hydra.nixos.org/build/229235370) [haskell.packages.ghc8107](https://hydra.nixos.org/eval/1798340?filter=haskell.packages.ghc8107.weeder)
  - [[:iphone::x:]](https://hydra.nixos.org/build/229222496) [[:penguin::x:]](https://hydra.nixos.org/build/229217622) [haskell.packages.ghc902](https://hydra.nixos.org/eval/1798340?filter=haskell.packages.ghc902.weeder)
  - [[:iphone::x:]](https://hydra.nixos.org/build/229240056) [[:penguin::x:]](https://hydra.nixos.org/build/229239391) [haskell.packages.ghc924](https://hydra.nixos.org/eval/1798340?filter=haskell.packages.ghc924.weeder)
  - [[:iphone::x:]](https://hydra.nixos.org/build/229243714) [[:penguin::x:]](https://hydra.nixos.org/build/229236342) [haskell.packages.ghc925](https://hydra.nixos.org/eval/1798340?filter=haskell.packages.ghc925.weeder)
  - [[:iphone::x:]](https://hydra.nixos.org/build/229233425) [[:penguin::x:]](https://hydra.nixos.org/build/229229401) [haskell.packages.ghc926](https://hydra.nixos.org/eval/1798340?filter=haskell.packages.ghc926.weeder)
  - [[:iphone::x:]](https://hydra.nixos.org/build/229224088) [[:penguin::x:]](https://hydra.nixos.org/build/229223205) [haskell.packages.ghc927](https://hydra.nixos.org/eval/1798340?filter=haskell.packages.ghc927.weeder)
  - [[:iphone::x:]](https://hydra.nixos.org/build/229219258) [[:penguin::x:]](https://hydra.nixos.org/build/229244526) [haskell.packages.ghc928](https://hydra.nixos.org/eval/1798340?filter=haskell.packages.ghc928.weeder)
  - [[:iphone::heavy_check_mark:]](https://hydra.nixos.org/build/229241457) [[:penguin::heavy_check_mark:]](https://hydra.nixos.org/build/229222199) [haskell.packages.ghc945](https://hydra.nixos.org/eval/1798340?filter=haskell.packages.ghc945.weeder)
  - [[:iphone::heavy_check_mark:]](https://hydra.nixos.org/build/229229468) [[:penguin::heavy_check_mark:]](https://hydra.nixos.org/build/229220983) [haskell.packages.ghc962](https://hydra.nixos.org/eval/1798340?filter=haskell.packages.ghc962.weeder)
  - [[:iphone::heavy_check_mark:]](https://hydra.nixos.org/build/229228133) [[:penguin::heavy_check_mark:]](https://hydra.nixos.org/build/229233837) [haskellPackages](https://hydra.nixos.org/eval/1798340?filter=haskellPackages.weeder)
#### Maintained Linux packages with failed dependency
- [ ] [[:iphone::heavy_exclamation_mark:]](https://hydra.nixos.org/build/230569175) [[:penguin::heavy_exclamation_mark:]](https://hydra.nixos.org/build/230565580) [haskellPackages.binrep](https://hydra.nixos.org/eval/1798340?filter=haskellPackages.binrep) @raehik
- [ ] [[:iphone::heavy_exclamation_mark:]](https://hydra.nixos.org/build/229231259) [[:penguin::heavy_exclamation_mark:]](https://hydra.nixos.org/build/229226340) [haskellPackages.blockfrost-client](https://hydra.nixos.org/eval/1798340?filter=haskellPackages.blockfrost-client) @sorki
- [ ] [[:penguin::heavy_exclamation_mark:]](https://hydra.nixos.org/build/230567709) [haskellPackages.bytepatch](https://hydra.nixos.org/eval/1798340?filter=haskellPackages.bytepatch) @raehik
- [ ] [[:iphone::heavy_exclamation_mark:]](https://hydra.nixos.org/build/229224117) [[:penguin::heavy_exclamation_mark:]](https://hydra.nixos.org/build/229220214) [haskellPackages.cabal-flatpak](https://hydra.nixos.org/eval/1798340?filter=haskellPackages.cabal-flatpak) @thielema
- [ ] [cabal2nix](https://hydra.nixos.org/eval/1798340?filter=cabal2nix) @sternenseemann
  - [[:iphone::heavy_check_mark:]](https://hydra.nixos.org/build/230405440) [[:penguin::heavy_check_mark:]](https://hydra.nixos.org/build/230405453) [toplevel](https://hydra.nixos.org/eval/1798340?filter=cabal2nix)
  - [[:iphone::heavy_check_mark:]](https://hydra.nixos.org/build/229233115) [[:penguin::heavy_check_mark:]](https://hydra.nixos.org/build/229233861) [haskell.packages.ghc8107](https://hydra.nixos.org/eval/1798340?filter=haskell.packages.ghc8107.cabal2nix)
  - [[:iphone::heavy_check_mark:]](https://hydra.nixos.org/build/229235485) [[:penguin::heavy_check_mark:]](https://hydra.nixos.org/build/229232737) [haskell.packages.ghc884](https://hydra.nixos.org/eval/1798340?filter=haskell.packages.ghc884.cabal2nix)
  - [[:iphone::heavy_check_mark:]](https://hydra.nixos.org/build/229235083) [[:penguin::heavy_check_mark:]](https://hydra.nixos.org/build/229226868) [haskell.packages.ghc902](https://hydra.nixos.org/eval/1798340?filter=haskell.packages.ghc902.cabal2nix)
  - [[:iphone::heavy_check_mark:]](https://hydra.nixos.org/build/229217642) [[:penguin::heavy_check_mark:]](https://hydra.nixos.org/build/229227919) [haskell.packages.ghc924](https://hydra.nixos.org/eval/1798340?filter=haskell.packages.ghc924.cabal2nix)
  - [[:iphone::heavy_check_mark:]](https://hydra.nixos.org/build/229234672) [[:penguin::heavy_check_mark:]](https://hydra.nixos.org/build/229218291) [haskell.packages.ghc925](https://hydra.nixos.org/eval/1798340?filter=haskell.packages.ghc925.cabal2nix)
  - [[:iphone::heavy_check_mark:]](https://hydra.nixos.org/build/229232968) [[:penguin::heavy_check_mark:]](https://hydra.nixos.org/build/229226910) [haskell.packages.ghc926](https://hydra.nixos.org/eval/1798340?filter=haskell.packages.ghc926.cabal2nix)
  - [[:iphone::heavy_check_mark:]](https://hydra.nixos.org/build/229234524) [[:penguin::heavy_check_mark:]](https://hydra.nixos.org/build/229240399) [haskell.packages.ghc927](https://hydra.nixos.org/eval/1798340?filter=haskell.packages.ghc927.cabal2nix)
  - [[:iphone::heavy_check_mark:]](https://hydra.nixos.org/build/229222520) [[:penguin::heavy_check_mark:]](https://hydra.nixos.org/build/229223017) [haskell.packages.ghc928](https://hydra.nixos.org/eval/1798340?filter=haskell.packages.ghc928.cabal2nix)
  - [[:iphone::heavy_check_mark:]](https://hydra.nixos.org/build/229237188) [[:penguin::heavy_check_mark:]](https://hydra.nixos.org/build/229230014) [haskell.packages.ghc945](https://hydra.nixos.org/eval/1798340?filter=haskell.packages.ghc945.cabal2nix)
  - [[:iphone::heavy_exclamation_mark:]](https://hydra.nixos.org/build/229227163) [[:penguin::heavy_check_mark:]](https://hydra.nixos.org/build/229231643) [haskell.packages.ghc962](https://hydra.nixos.org/eval/1798340?filter=haskell.packages.ghc962.cabal2nix)
  - [[:iphone::heavy_check_mark:]](https://hydra.nixos.org/build/229242228) [[:penguin::heavy_check_mark:]](https://hydra.nixos.org/build/229245010) [haskellPackages](https://hydra.nixos.org/eval/1798340?filter=haskellPackages.cabal2nix)
  -  [[:penguin::heavy_check_mark:]](https://hydra.nixos.org/build/229229136) [pkgsStatic.haskell.packages.native-bignum.ghc928](https://hydra.nixos.org/eval/1798340?filter=pkgsStatic.haskell.packages.native-bignum.ghc928.cabal2nix)
  -  [[:penguin::heavy_check_mark:]](https://hydra.nixos.org/build/229221108) [pkgsStatic.haskellPackages](https://hydra.nixos.org/eval/1798340?filter=pkgsStatic.haskellPackages.cabal2nix)
- [ ] [emanote](https://hydra.nixos.org/eval/1798340?filter=emanote) @maralorn
  - [[:iphone::heavy_exclamation_mark:]](https://hydra.nixos.org/build/230278167) [[:penguin::heavy_exclamation_mark:]](https://hydra.nixos.org/build/230278169) [toplevel](https://hydra.nixos.org/eval/1798340?filter=emanote)
  - [[:iphone::heavy_exclamation_mark:]](https://hydra.nixos.org/build/230278168) [[:penguin::heavy_exclamation_mark:]](https://hydra.nixos.org/build/230278166) [haskellPackages](https://hydra.nixos.org/eval/1798340?filter=haskellPackages.emanote)
- [ ] [glirc](https://hydra.nixos.org/eval/1798340?filter=glirc) @Kiwi
  - [[:iphone::heavy_exclamation_mark:]](https://hydra.nixos.org/build/229227142) [[:penguin::heavy_exclamation_mark:]](https://hydra.nixos.org/build/229229451) [toplevel](https://hydra.nixos.org/eval/1798340?filter=glirc)
  - [[:iphone::heavy_exclamation_mark:]](https://hydra.nixos.org/build/229227959) [[:penguin::heavy_exclamation_mark:]](https://hydra.nixos.org/build/229224363) [haskellPackages](https://hydra.nixos.org/eval/1798340?filter=haskellPackages.glirc)
- [x] [haskell-language-server](https://hydra.nixos.org/eval/1798340?filter=haskell-language-server) @maralorn
  - [[:iphone::heavy_check_mark:]](https://hydra.nixos.org/build/229238411) [[:penguin::heavy_check_mark:]](https://hydra.nixos.org/build/229218722) [toplevel](https://hydra.nixos.org/eval/1798340?filter=haskell-language-server)
  - [[:iphone::heavy_exclamation_mark:]](https://hydra.nixos.org/build/229964556) [[:penguin::heavy_exclamation_mark:]](https://hydra.nixos.org/build/229964547) [haskell.packages.ghc8107](https://hydra.nixos.org/eval/1798340?filter=haskell.packages.ghc8107.haskell-language-server)
  - [[:iphone::heavy_exclamation_mark:]](https://hydra.nixos.org/build/229236831) [[:penguin::heavy_exclamation_mark:]](https://hydra.nixos.org/build/229219734) [haskell.packages.ghc902](https://hydra.nixos.org/eval/1798340?filter=haskell.packages.ghc902.haskell-language-server)
  - [[:iphone::heavy_exclamation_mark:]](https://hydra.nixos.org/build/229234849) [[:penguin::heavy_exclamation_mark:]](https://hydra.nixos.org/build/229222505) [haskell.packages.ghc924](https://hydra.nixos.org/eval/1798340?filter=haskell.packages.ghc924.haskell-language-server)
  - [[:iphone::heavy_exclamation_mark:]](https://hydra.nixos.org/build/229221654) [[:penguin::heavy_exclamation_mark:]](https://hydra.nixos.org/build/229233136) [haskell.packages.ghc925](https://hydra.nixos.org/eval/1798340?filter=haskell.packages.ghc925.haskell-language-server)
  - [[:iphone::heavy_exclamation_mark:]](https://hydra.nixos.org/build/229224651) [[:penguin::heavy_exclamation_mark:]](https://hydra.nixos.org/build/229225397) [haskell.packages.ghc926](https://hydra.nixos.org/eval/1798340?filter=haskell.packages.ghc926.haskell-language-server)
  - [[:iphone::heavy_exclamation_mark:]](https://hydra.nixos.org/build/229222707) [[:penguin::heavy_exclamation_mark:]](https://hydra.nixos.org/build/229229042) [haskell.packages.ghc927](https://hydra.nixos.org/eval/1798340?filter=haskell.packages.ghc927.haskell-language-server)
  - [[:iphone::heavy_exclamation_mark:]](https://hydra.nixos.org/build/229232814) [[:penguin::heavy_exclamation_mark:]](https://hydra.nixos.org/build/229232840) [haskell.packages.ghc928](https://hydra.nixos.org/eval/1798340?filter=haskell.packages.ghc928.haskell-language-server)
  - [[:iphone::heavy_check_mark:]](https://hydra.nixos.org/build/229242019) [[:penguin::heavy_check_mark:]](https://hydra.nixos.org/build/229223998) [haskell.packages.ghc945](https://hydra.nixos.org/eval/1798340?filter=haskell.packages.ghc945.haskell-language-server)
  - [[:iphone::heavy_check_mark:]](https://hydra.nixos.org/build/229233557) [[:penguin::heavy_check_mark:]](https://hydra.nixos.org/build/229236022) [haskell.packages.ghc962](https://hydra.nixos.org/eval/1798340?filter=haskell.packages.ghc962.haskell-language-server)
  - [[:iphone::heavy_check_mark:]](https://hydra.nixos.org/build/229230488) [[:penguin::heavy_check_mark:]](https://hydra.nixos.org/build/229220065) [haskellPackages](https://hydra.nixos.org/eval/1798340?filter=haskellPackages.haskell-language-server)
- [ ] [[:iphone::heavy_exclamation_mark:]](https://hydra.nixos.org/build/229233891) [[:penguin::heavy_exclamation_mark:]](https://hydra.nixos.org/build/229237797) [haskellPackages.hasura-ekg-json](https://hydra.nixos.org/eval/1798340?filter=haskellPackages.hasura-ekg-json) @Lassulus
- [ ] [[:penguin::heavy_exclamation_mark:]](https://hydra.nixos.org/build/230573468) [maintained](https://hydra.nixos.org/eval/1798340?filter=maintained) @cdepillabout @expipiplus1 @maralorn @sternenseemann
- [ ] [[:penguin::heavy_exclamation_mark:]](https://hydra.nixos.org/build/230564875) [mergeable](https://hydra.nixos.org/eval/1798340?filter=mergeable) @cdepillabout @expipiplus1 @maralorn @sternenseemann
- [ ] [[:iphone::heavy_exclamation_mark:]](https://hydra.nixos.org/build/229230522) [[:penguin::heavy_exclamation_mark:]](https://hydra.nixos.org/build/229219747) [haskellPackages.pg-client](https://hydra.nixos.org/eval/1798340?filter=haskellPackages.pg-client) @Lassulus
- [x] [[:penguin::heavy_exclamation_mark:]](https://hydra.nixos.org/build/230570164) [haskellPackages.reflex-dom](https://hydra.nixos.org/eval/1798340?filter=haskellPackages.reflex-dom) @maralorn
- [x] [[:iphone::heavy_exclamation_mark:]](https://hydra.nixos.org/build/230573325) [[:penguin::heavy_exclamation_mark:]](https://hydra.nixos.org/build/230573293) [tamarin-prover](https://hydra.nixos.org/eval/1798340?filter=tamarin-prover) @thoughtpolice
