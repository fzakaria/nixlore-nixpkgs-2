From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] haskellPackages: update stackage and hackage
Date: Sat, 15 Jan 2022 15:09:37 +0000
Message-ID: <154461.c1013697675@nixpkgs.nixlore.dev>
In-Reply-To: <154461@nixpkgs.nixlore.dev>
References: <154461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154461#issuecomment-1013697675
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @mic92

On Sat, Jan 15, 2022, 15:20 Ellie Hermaszewska ***@***.***>
wrote:

> haskell-updates build report from hydra
> <https://hydra.nixos.org/jobset/nixpkgs/haskell-updates>
>
> *evaluation 1738199 <https://hydra.nixos.org/eval/1738199> of nixpkgs
> commit 9a99754
> <https://github.com/NixOS/nixpkgs/commits/9a99754c20aa47ac3d744934c96d16616d4eb14e>
> as of 2022-01-15 12:21 UTC*
>
> 🔴 *Branch not mergeable*
>
>    - Too many outstanding jobs on x86_64-linux.
>    - Too many outstanding jobs on aarch64-linux.
>    - maintained jobset failed.
>    - mergeable jobset is not finished.
>
> Build summary
> Platform Failed ❌ DependencyFailed ❗ TimedOut ⌛🚫 Unfinished ⏳ Success ✔️
> aarch64-linux 📱
> <https://hydra.nixos.org/eval/1738199?filter=.aarch64-linux> 25 30 4 328
> 6812
> x86_64-darwin 🍎
> <https://hydra.nixos.org/eval/1738199?filter=.x86_64-darwin> 66 42 9 7014
> x86_64-linux 🐧
> <https://hydra.nixos.org/eval/1738199?filter=.x86_64-linux> 7 9 158 7059 Maintained
> packages with build failure
>
>    - haskell-ci <https://hydra.nixos.org/eval/1738199?filter=haskell-ci>
>    @sternenseemann <https://github.com/sternenseemann>
>       - [📱❌] <https://hydra.nixos.org/build/163744614> [🍎❌]
>       <https://hydra.nixos.org/build/163745024> [🐧❌]
>       <https://hydra.nixos.org/build/163744720> toplevel
>       <https://hydra.nixos.org/eval/1738199?filter=haskell-ci>
>       - [📱❌] <https://hydra.nixos.org/build/163744581> [🍎❌]
>       <https://hydra.nixos.org/build/163745192> [🐧❌]
>       <https://hydra.nixos.org/build/163745050> haskellPackages
>       <https://hydra.nixos.org/eval/1738199?filter=haskellPackages.haskell-ci>
>    - hercules-ci-agent
>    <https://hydra.nixos.org/eval/1738199?filter=hercules-ci-agent>
>    @roberth <https://github.com/roberth>
>       - [📱⏳] <https://hydra.nixos.org/build/164539188> [🍎❌]
>       <https://hydra.nixos.org/build/164539014> [🐧⏳]
>       <https://hydra.nixos.org/build/164538920> toplevel
>       <https://hydra.nixos.org/eval/1738199?filter=hercules-ci-agent>
>       - [📱⏳] <https://hydra.nixos.org/build/164538896> [🍎❌]
>       <https://hydra.nixos.org/build/164538915> [🐧⏳]
>       <https://hydra.nixos.org/build/164538991> haskellPackages
>       <https://hydra.nixos.org/eval/1738199?filter=haskellPackages.hercules-ci-agent>
>    - [📱❌] <https://hydra.nixos.org/build/163745012> [🍎❌]
>    <https://hydra.nixos.org/build/163744913> [🐧❌]
>    <https://hydra.nixos.org/build/163744619> haskellPackages.hnix
>    <https://hydra.nixos.org/eval/1738199?filter=haskellPackages.hnix>
>    @Anton-Latukha <https://github.com/Anton-Latukha>
>
> Maintained packages with failed dependency
>
>    - cabal-install
>    <https://hydra.nixos.org/eval/1738199?filter=cabal-install> @peti
>    <https://github.com/peti>
>       - [📱⏳] <https://hydra.nixos.org/build/164539033> [🍎✔️]
>       <https://hydra.nixos.org/build/164538887> [🐧⏳]
>       <https://hydra.nixos.org/build/164538895> toplevel
>       <https://hydra.nixos.org/eval/1738199?filter=cabal-install>
>       - [📱⏳] <https://hydra.nixos.org/build/164538930> [🍎✔️]
>       <https://hydra.nixos.org/build/164538875> [🐧⏳]
>       <https://hydra.nixos.org/build/164539071> haskell.packages.ghc8107
>       <https://hydra.nixos.org/eval/1738199?filter=haskell.packages.ghc8107.cabal-install>
>       - [📱⏳] <https://hydra.nixos.org/build/164539086> [🍎✔️]
>       <https://hydra.nixos.org/build/164539013> [🐧⏳]
>       <https://hydra.nixos.org/build/164539184> haskell.packages.ghc884
>       <https://hydra.nixos.org/eval/1738199?filter=haskell.packages.ghc884.cabal-install>
>       - [📱⏳] <https://hydra.nixos.org/build/164539133> [🍎✔️]
>       <https://hydra.nixos.org/build/164538891> [🐧⏳]
>       <https://hydra.nixos.org/build/164539104> haskell.packages.ghc902
>       <https://hydra.nixos.org/eval/1738199?filter=haskell.packages.ghc902.cabal-install>
>       - [📱❗] <https://hydra.nixos.org/build/164538999> [🍎✔️]
>       <https://hydra.nixos.org/build/164539125> [🐧⏳]
>       <https://hydra.nixos.org/build/164539030> haskell.packages.ghc921
>       <https://hydra.nixos.org/eval/1738199?filter=haskell.packages.ghc921.cabal-install>
>       - [📱⏳] <https://hydra.nixos.org/build/164539168> [🍎✔️]
>       <https://hydra.nixos.org/build/164538897> [🐧⏳]
>       <https://hydra.nixos.org/build/164539081> haskellPackages
>       <https://hydra.nixos.org/eval/1738199?filter=haskellPackages.cabal-install>
>    - cabal2nix <https://hydra.nixos.org/eval/1738199?filter=cabal2nix>
>    @peti <https://github.com/peti>
>       - [📱⏳] <https://hydra.nixos.org/build/164453551> [🍎✔️]
>       <https://hydra.nixos.org/build/164214275> [🐧✔️]
>       <https://hydra.nixos.org/build/164453522> toplevel
>       <https://hydra.nixos.org/eval/1738199?filter=cabal2nix>
>       - [📱✔️] <https://hydra.nixos.org/build/163597272> [🍎✔️]
>       <https://hydra.nixos.org/build/163591387> [🐧✔️]
>       <https://hydra.nixos.org/build/163611253> haskell.packages.ghc8107
>       <https://hydra.nixos.org/eval/1738199?filter=haskell.packages.ghc8107.cabal2nix>
>       - [📱✔️] <https://hydra.nixos.org/build/163604484> [🍎✔️]
>       <https://hydra.nixos.org/build/163601521> [🐧✔️]
>       <https://hydra.nixos.org/build/163603433> haskell.packages.ghc884
>       <https://hydra.nixos.org/eval/1738199?filter=haskell.packages.ghc884.cabal2nix>
>       - [📱✔️] <https://hydra.nixos.org/build/163597489> [🍎✔️]
>       <https://hydra.nixos.org/build/163611108> [🐧✔️]
>       <https://hydra.nixos.org/build/163602292> haskell.packages.ghc902
>       <https://hydra.nixos.org/eval/1738199?filter=haskell.packages.ghc902.cabal2nix>
>       - [📱❗] <https://hydra.nixos.org/build/164538845> [🍎✔️]
>       <https://hydra.nixos.org/build/164538843> [🐧⏳]
>       <https://hydra.nixos.org/build/164538841> haskell.packages.ghc921
>       <https://hydra.nixos.org/eval/1738199?filter=haskell.packages.ghc921.cabal2nix>
>       - [📱✔️] <https://hydra.nixos.org/build/163608629> [🍎✔️]
>       <https://hydra.nixos.org/build/163608774> [🐧✔️]
>       <https://hydra.nixos.org/build/163604679> haskellPackages
>       <https://hydra.nixos.org/eval/1738199?filter=haskellPackages.cabal2nix>
>    - dhall-nix <https://hydra.nixos.org/eval/1738199?filter=dhall-nix>
>    @Gabriel439 <https://github.com/Gabriel439>
>       - [📱❗] <https://hydra.nixos.org/build/163745091> [🍎❗]
>       <https://hydra.nixos.org/build/163745104> [🐧❗]
>       <https://hydra.nixos.org/build/163744536> toplevel
>       <https://hydra.nixos.org/eval/1738199?filter=dhall-nix>
>       - [📱❗] <https://hydra.nixos.org/build/163744576> [🍎❗]
>       <https://hydra.nixos.org/build/163744678> [🐧❗]
>       <https://hydra.nixos.org/build/163744415> haskellPackages
>       <https://hydra.nixos.org/eval/1738199?filter=haskellPackages.dhall-nix>
>    - [📱❗] <https://hydra.nixos.org/build/164538889> [🍎❗]
>    <https://hydra.nixos.org/build/163744856> [🐧❗]
>    <https://hydra.nixos.org/build/164539075> haskellPackages.dhall-nixpkgs
>    <https://hydra.nixos.org/eval/1738199?filter=haskellPackages.dhall-nixpkgs>
>    @Gabriel439 <https://github.com/Gabriel439>
>    - [📱⏳] <https://hydra.nixos.org/build/164538987> [🍎❗]
>    <https://hydra.nixos.org/build/164539034> [🐧⏳]
>    <https://hydra.nixos.org/build/164539026> hci
>    <https://hydra.nixos.org/eval/1738199?filter=hci> @roberth
>    <https://github.com/roberth>
>    - [📱⏳] <https://hydra.nixos.org/build/164538851> [🍎❗]
>    <https://hydra.nixos.org/build/164539038> [🐧⏳]
>    <https://hydra.nixos.org/build/164539099>
>    haskellPackages.hercules-ci-cli
>    <https://hydra.nixos.org/eval/1738199?filter=haskellPackages.hercules-ci-cli>
>    @roberth <https://github.com/roberth>
>    - hlint <https://hydra.nixos.org/eval/1738199?filter=hlint> @maralorn
>    <https://github.com/maralorn>
>       - [📱✔️] <https://hydra.nixos.org/build/163609575> [🍎✔️]
>       <https://hydra.nixos.org/build/163598278> [🐧✔️]
>       <https://hydra.nixos.org/build/163610406> toplevel
>       <https://hydra.nixos.org/eval/1738199?filter=hlint>
>       - [📱✔️] <https://hydra.nixos.org/build/163601894> [🍎✔️]
>       <https://hydra.nixos.org/build/163611650> [🐧✔️]
>       <https://hydra.nixos.org/build/163592382> haskell.packages.ghc8107
>       <https://hydra.nixos.org/eval/1738199?filter=haskell.packages.ghc8107.hlint>
>       - [📱✔️] <https://hydra.nixos.org/build/163592070> [🍎✔️]
>       <https://hydra.nixos.org/build/163602919> [🐧✔️]
>       <https://hydra.nixos.org/build/163594627> haskell.packages.ghc884
>       <https://hydra.nixos.org/eval/1738199?filter=haskell.packages.ghc884.hlint>
>       - [📱✔️] <https://hydra.nixos.org/build/163608879> [🍎✔️]
>       <https://hydra.nixos.org/build/163601630> [🐧✔️]
>       <https://hydra.nixos.org/build/163600678> haskell.packages.ghc902
>       <https://hydra.nixos.org/eval/1738199?filter=haskell.packages.ghc902.hlint>
>       - [📱❗] <https://hydra.nixos.org/build/164538838> [🍎✔️]
>       <https://hydra.nixos.org/build/164538846> [🐧⏳]
>       <https://hydra.nixos.org/build/164538840> haskell.packages.ghc921
>       <https://hydra.nixos.org/eval/1738199?filter=haskell.packages.ghc921.hlint>
>       - [📱✔️] <https://hydra.nixos.org/build/163610780> [🍎✔️]
>       <https://hydra.nixos.org/build/163605141> [🐧✔️]
>       <https://hydra.nixos.org/build/163608752> haskellPackages
>       <https://hydra.nixos.org/eval/1738199?filter=haskellPackages.hlint>
>    - hsdns <https://hydra.nixos.org/eval/1738199?filter=hsdns> @peti
>    <https://github.com/peti>
>       - [📱✔️] <https://hydra.nixos.org/build/163598299> [🍎✔️]
>       <https://hydra.nixos.org/build/163593462> [🐧✔️]
>       <https://hydra.nixos.org/build/163597083> haskell.packages.ghc8107
>       <https://hydra.nixos.org/eval/1738199?filter=haskell.packages.ghc8107.hsdns>
>       - [📱✔️] <https://hydra.nixos.org/build/163606362> [🍎✔️]
>       <https://hydra.nixos.org/build/163599425> [🐧✔️]
>       <https://hydra.nixos.org/build/163594078> haskell.packages.ghc884
>       <https://hydra.nixos.org/eval/1738199?filter=haskell.packages.ghc884.hsdns>
>       - [📱✔️] <https://hydra.nixos.org/build/163603200> [🍎✔️]
>       <https://hydra.nixos.org/build/163610922> [🐧✔️]
>       <https://hydra.nixos.org/build/163609631> haskell.packages.ghc902
>       <https://hydra.nixos.org/eval/1738199?filter=haskell.packages.ghc902.hsdns>
>       - [📱❗] <https://hydra.nixos.org/build/163594191> [🍎✔️]
>       <https://hydra.nixos.org/build/163608079> [🐧✔️]
>       <https://hydra.nixos.org/build/163600158> haskell.packages.ghc921
>       <https://hydra.nixos.org/eval/1738199?filter=haskell.packages.ghc921.hsdns>
>       - [📱✔️] <https://hydra.nixos.org/build/163595651> [🍎✔️]
>       <https://hydra.nixos.org/build/163603397> [🐧✔️]
>       <https://hydra.nixos.org/build/163608482> haskellPackages
>       <https://hydra.nixos.org/eval/1738199?filter=haskellPackages.hsdns>
>    - language-nix
>    <https://hydra.nixos.org/eval/1738199?filter=language-nix> @peti
>    <https://github.com/peti>
>       - [📱✔️] <https://hydra.nixos.org/build/163590721> [🍎✔️]
>       <https://hydra.nixos.org/build/163609266> [🐧✔️]
>       <https://hydra.nixos.org/build/163609520> haskell.packages.ghc8107
>       <https://hydra.nixos.org/eval/1738199?filter=haskell.packages.ghc8107.language-nix>
>       - [📱✔️] <https://hydra.nixos.org/build/163594370> [🍎✔️]
>       <https://hydra.nixos.org/build/163611492> [🐧✔️]
>       <https://hydra.nixos.org/build/163608247> haskell.packages.ghc884
>       <https://hydra.nixos.org/eval/1738199?filter=haskell.packages.ghc884.language-nix>
>       - [📱✔️] <https://hydra.nixos.org/build/163607274> [🍎✔️]
>       <https://hydra.nixos.org/build/163609567> [🐧✔️]
>       <https://hydra.nixos.org/build/163592768> haskell.packages.ghc902
>       <https://hydra.nixos.org/eval/1738199?filter=haskell.packages.ghc902.language-nix>
>       - [📱❗] <https://hydra.nixos.org/build/164538827> [🍎✔️]
>       <https://hydra.nixos.org/build/164538819> [🐧⏳]
>       <https://hydra.nixos.org/build/164538821> haskell.packages.ghc921
>       <https://hydra.nixos.org/eval/1738199?filter=haskell.packages.ghc921.language-nix>
>       - [📱✔️] <https://hydra.nixos.org/build/163601912> [🍎✔️]
>       <https://hydra.nixos.org/build/163592566> [🐧✔️]
>       <https://hydra.nixos.org/build/163604792> haskellPackages
>       <https://hydra.nixos.org/eval/1738199?filter=haskellPackages.language-nix>
>    - [🐧❗] <https://hydra.nixos.org/build/164539053> maintained
>    <https://hydra.nixos.org/eval/1738199?filter=maintained> @cdepillabout
>    <https://github.com/cdepillabout> @expipiplus1
>    <https://github.com/expipiplus1> @maralorn
>    <https://github.com/maralorn> @sternenseemann
>    <https://github.com/sternenseemann>
>    - nix-linter <https://hydra.nixos.org/eval/1738199?filter=nix-linter>
>    @marsam <https://github.com/marsam>
>       - [📱❗] <https://hydra.nixos.org/build/163744801> [🍎❗]
>       <https://hydra.nixos.org/build/163744770> [🐧❗]
>       <https://hydra.nixos.org/build/163744608> toplevel
>       <https://hydra.nixos.org/eval/1738199?filter=nix-linter>
>       - [📱❗] <https://hydra.nixos.org/build/163744719> [🍎❗]
>       <https://hydra.nixos.org/build/163744895> [🐧❗]
>       <https://hydra.nixos.org/build/163744590> haskellPackages
>       <https://hydra.nixos.org/eval/1738199?filter=haskellPackages.nix-linter>
>    - titlecase <https://hydra.nixos.org/eval/1738199?filter=titlecase>
>    @peti <https://github.com/peti>
>       - [📱✔️] <https://hydra.nixos.org/build/163603558> [🍎✔️]
>       <https://hydra.nixos.org/build/163610959> [🐧✔️]
>       <https://hydra.nixos.org/build/163611365> haskell.packages.ghc8107
>       <https://hydra.nixos.org/eval/1738199?filter=haskell.packages.ghc8107.titlecase>
>       - [📱✔️] <https://hydra.nixos.org/build/163593759> [🍎✔️]
>       <https://hydra.nixos.org/build/163605317> [🐧✔️]
>       <https://hydra.nixos.org/build/163605764> haskell.packages.ghc884
>       <https://hydra.nixos.org/eval/1738199?filter=haskell.packages.ghc884.titlecase>
>       - [📱✔️] <https://hydra.nixos.org/build/163605202> [🍎✔️]
>       <https://hydra.nixos.org/build/163591651> [🐧✔️]
>       <https://hydra.nixos.org/build/163609862> haskell.packages.ghc902
>       <https://hydra.nixos.org/eval/1738199?filter=haskell.packages.ghc902.titlecase>
>       - [📱❗] <https://hydra.nixos.org/build/163609780> [🍎✔️]
>       <https://hydra.nixos.org/build/163599542> [🐧✔️]
>       <https://hydra.nixos.org/build/163606707> haskell.packages.ghc921
>       <https://hydra.nixos.org/eval/1738199?filter=haskell.packages.ghc921.titlecase>
>       - [📱✔️] <https://hydra.nixos.org/build/163609027> [🍎✔️]
>       <https://hydra.nixos.org/build/163592902> [🐧✔️]
>       <https://hydra.nixos.org/build/163604853> haskellPackages
>       <https://hydra.nixos.org/eval/1738199?filter=haskellPackages.titlecase>
>    - update-nix-fetchgit
>    <https://hydra.nixos.org/eval/1738199?filter=update-nix-fetchgit>
>    @expipiplus1 <https://github.com/expipiplus1> @sorki
>    <https://github.com/sorki>
>       - [📱❗] <https://hydra.nixos.org/build/164453417> [🍎❗]
>       <https://hydra.nixos.org/build/163744945> [🐧❗]
>       <https://hydra.nixos.org/build/164453780> toplevel
>       <https://hydra.nixos.org/eval/1738199?filter=update-nix-fetchgit>
>       - [📱❗] <https://hydra.nixos.org/build/164453419> [🍎❗]
>       <https://hydra.nixos.org/build/163744884> [🐧❗]
>       <https://hydra.nixos.org/build/164453422> haskellPackages
>       <https://hydra.nixos.org/eval/1738199?filter=haskellPackages.update-nix-fetchgit>
>    - [📱❗] <https://hydra.nixos.org/build/163744429> [🍎❗]
>    <https://hydra.nixos.org/build/163744908> [🐧❗]
>    <https://hydra.nixos.org/build/163744558> haskellPackages.yarn2nix
>    <https://hydra.nixos.org/eval/1738199?filter=haskellPackages.yarn2nix>
>    @sternenseemann <https://github.com/sternenseemann>
>
> Unmaintained packages with build failure 79 job(s)
>
>    - [📱✔️] <https://hydra.nixos.org/build/163602909> [🍎❌]
>    <https://hydra.nixos.org/build/163593731> [🐧✔️]
>    <https://hydra.nixos.org/build/163595162> haskellPackages.di-core
>    <https://hydra.nixos.org/eval/1738199?filter=haskellPackages.di-core>
>    ⤴️ 7 | 11
>    - [📱✔️] <https://hydra.nixos.org/build/163594891> [🍎❌]
>    <https://hydra.nixos.org/build/163597672> [🐧✔️]
>    <https://hydra.nixos.org/build/163598563> haskellPackages.thyme
>    <https://hydra.nixos.org/eval/1738199?filter=haskellPackages.thyme> ⤴️
>    6 | 15
>    - [📱✔️] <https://hydra.nixos.org/build/163608679> [🍎❌]
>    <https://hydra.nixos.org/build/163595310> [🐧✔️]
>    <https://hydra.nixos.org/build/163610043> haskellPackages.nri-prelude
>    <https://hydra.nixos.org/eval/1738199?filter=haskellPackages.nri-prelude>
>    ⤴️ 5 | 7
>    - [📱⏳] <https://hydra.nixos.org/build/164539137> [🍎❌]
>    <https://hydra.nixos.org/build/163607032> [🐧⏳]
>    <https://hydra.nixos.org/build/164539124> haskellPackages.exinst
>    <https://hydra.nixos.org/eval/1738199?filter=haskellPackages.exinst> ⤴️
>    4 | 6
>    - [📱❌] <https://hydra.nixos.org/build/163609441> [🍎❌]
>    <https://hydra.nixos.org/build/163607846> [🐧✔️]
>    <https://hydra.nixos.org/build/163607078> haskellPackages.ptr-poker
>    <https://hydra.nixos.org/eval/1738199?filter=haskellPackages.ptr-poker>
>    ⤴️ 3 | 4
>    - [📱❌] <https://hydra.nixos.org/build/163607420> [🍎✔️]
>    <https://hydra.nixos.org/build/163599554> [🐧✔️]
>    <https://hydra.nixos.org/build/163611279> haskellPackages.twitter-types
>    <https://hydra.nixos.org/eval/1738199?filter=haskellPackages.twitter-types>
>    ⤴️ 2 | 4
>    - [📱❌] <https://hydra.nixos.org/build/163744771> [🍎❌]
>    <https://hydra.nixos.org/build/163744634> [🐧❌]
>    <https://hydra.nixos.org/build/163744601> haskellPackages.captcha-core
>    <https://hydra.nixos.org/eval/1738199?filter=haskellPackages.captcha-core>
>    ⤴️ 2 | 2
>    - [📱❌] <https://hydra.nixos.org/build/163606438> [🍎✔️]
>    <https://hydra.nixos.org/build/163606697> [🐧✔️]
>    <https://hydra.nixos.org/build/163611167> haskellPackages.long-double
>    <https://hydra.nixos.org/eval/1738199?filter=haskellPackages.long-double>
>    ⤴️ 2 | 2
>    - [📱❌] <https://hydra.nixos.org/build/163591938> [🍎✔️]
>    <https://hydra.nixos.org/build/163601510> [🐧✔️]
>    <https://hydra.nixos.org/build/163598995> haskellPackages.OrderedBits
>    <https://hydra.nixos.org/eval/1738199?filter=haskellPackages.OrderedBits>
>    ⤴️ 1 | 36
>    - [📱✔️] <https://hydra.nixos.org/build/163611639> [🍎❌]
>    <https://hydra.nixos.org/build/163594092> [🐧✔️]
>    <https://hydra.nixos.org/build/163592793>
>    haskellPackages.free-vector-spaces
>    <https://hydra.nixos.org/eval/1738199?filter=haskellPackages.free-vector-spaces>
>    ⤴️ 1 | 7
>    - [📱❌] <https://hydra.nixos.org/build/163600723> [🍎✔️]
>    <https://hydra.nixos.org/build/163608377> [🐧✔️]
>    <https://hydra.nixos.org/build/163594156> haskellPackages.quic
>    <https://hydra.nixos.org/eval/1738199?filter=haskellPackages.quic> ⤴️
>    1 | 2
>    - [📱❌] <https://hydra.nixos.org/build/163597825> [🍎❌]
>    <https://hydra.nixos.org/build/163601032> [🐧✔️]
>    <https://hydra.nixos.org/build/163590812> haskellPackages.easytensor
>    <https://hydra.nixos.org/eval/1738199?filter=haskellPackages.easytensor>
>    ⤴️ 1 | 1
>    - [📱⏳] <https://hydra.nixos.org/build/164453658> [🍎❌]
>    <https://hydra.nixos.org/build/163596155> [🐧✔️]
>    <https://hydra.nixos.org/build/164453784> haskellPackages.gi-gdkx11
>    <https://hydra.nixos.org/eval/1738199?filter=haskellPackages.gi-gdkx11>
>    ⤴️ 1 | 1
>    - [📱✔️] <https://hydra.nixos.org/build/163605853> [🍎❌]
>    <https://hydra.nixos.org/build/163611103> [🐧✔️]
>    <https://hydra.nixos.org/build/163610781> haskellPackages.keep-alive
>    <https://hydra.nixos.org/eval/1738199?filter=haskellPackages.keep-alive>
>    ⤴️ 1 | 1
>    - [📱✔️] <https://hydra.nixos.org/build/163595232> [🍎❌]
>    <https://hydra.nixos.org/build/163595695> [🐧✔️]
>    <https://hydra.nixos.org/build/163606208> haskellPackages.loc
>    <https://hydra.nixos.org/eval/1738199?filter=haskellPackages.loc> ⤴️ 1
>    | 1
>    - [📱❌] <https://hydra.nixos.org/build/163612271> [🍎✔️]
>    <https://hydra.nixos.org/build/163608437> [🐧✔️]
>    <https://hydra.nixos.org/build/163592805> haskellPackages.nlopt-haskell
>    <https://hydra.nixos.org/eval/1738199?filter=haskellPackages.nlopt-haskell>
>    ⤴️ 1 | 1
>    - [📱✔️] <https://hydra.nixos.org/build/163605243> [🍎❌]
>    <https://hydra.nixos.org/build/163591538> [🐧✔️]
>    <https://hydra.nixos.org/build/163600859> haskellPackages.opencv
>    <https://hydra.nixos.org/eval/1738199?filter=haskellPackages.opencv> ⤴️
>    1 | 1
>    - [📱✔️] <https://hydra.nixos.org/build/163745111> [🍎❌]
>    <https://hydra.nixos.org/build/163745238> [🐧✔️]
>    <https://hydra.nixos.org/build/163744503>
>    haskellPackages.sequence-formats
>    <https://hydra.nixos.org/eval/1738199?filter=haskellPackages.sequence-formats>
>    ⤴️ 1 | 1
>    - [📱❌] <https://hydra.nixos.org/build/163605312> [🍎✔️]
>    <https://hydra.nixos.org/build/163601951> [🐧✔️]
>    <https://hydra.nixos.org/build/163605994> haskellPackages.stm-queue
>    <https://hydra.nixos.org/eval/1738199?filter=haskellPackages.stm-queue>
>    ⤴️ 1 | 1
>    - [📱❌] <https://hydra.nixos.org/build/163602341> [🍎✔️]
>    <https://hydra.nixos.org/build/163592772> [🐧✔️]
>    <https://hydra.nixos.org/build/163600619>
>    haskellPackages.unicode-properties
>    <https://hydra.nixos.org/eval/1738199?filter=haskellPackages.unicode-properties>
>    ⤴️ 1 | 1
>    - [📱❌] <https://hydra.nixos.org/build/163598037>
>    <https://hydra.nixos.org/build/163601870>
>
>
