From: "yuuyins" <yuuyins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zrythm: 1.0.0-alpha.28.1.3 -> 1.0.0-beta.4.5.62; carla: 2.5.1 -> 2.5.3
Date: Tue, 21 Feb 2023 10:07:37 +0000
Message-ID: <217424.c1438200629@nixpkgs.nixlore.dev>
In-Reply-To: <217424@nixpkgs.nixlore.dev>
References: <217424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217424#issuecomment-1438200629
X-GitHub-Login: yuuyins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

these seem like some pkgs/development/haskell-modules

ofborg-eval-darwin 
```
error: reading from file: Connection reset by peer

       … while evaluating the attribute 'src' of the derivation 'memory-0.17.0'

       at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-6/pkgs/stdenv/generic/make-derivation.nix:293:7:

          292|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          293|       name =
             |       ^
          294|         let

       … while evaluating the attribute 'buildInputs' of the derivation 'cryptonite-0.30'

       at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-6/pkgs/stdenv/generic/make-derivation.nix:293:7:

          292|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          293|       name =
             |       ^
          294|         let

       … while evaluating the attribute 'buildInputs' of the derivation 'hpack-0.35.2'

       at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-6/pkgs/stdenv/generic/make-derivation.nix:293:7:

          292|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          293|       name =
             |       ^
          294|         let

       … while evaluating the attribute 'buildInputs' of the derivation 'cabal2nix-2.19.1'

       at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-6/pkgs/stdenv/generic/make-derivation.nix:293:7:

          292|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          293|       name =
             |       ^
          294|         let

       … while evaluating the attribute 'paths' of the derivation 'cabal2nix-2.19.1'

       at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-6/pkgs/stdenv/generic/make-derivation.nix:293:7:

          292|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          293|       name =
             |       ^
          294|         let

       … while evaluating the attribute 'outPath'

       at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-6/lib/customisation.nix:215:13:

          214|             drvPath = assert condition; drv.${outputName}.drvPath;
          215|             outPath = assert condition; drv.${outputName}.outPath;
             |             ^
          216|           };

       … while evaluating the attribute 'outPath'

       at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-6/lib/customisation.nix:245:13:

          244|           value = commonAttrs // {
          245|             outPath = output.outPath;
             |             ^
          246|             drvPath = output.drvPath;

       … while calling 'hydraJob'

       at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-6/lib/customisation.nix:229:14:

          228|      garbage collection. */
          229|   hydraJob = drv:
             |              ^
          230|     let

       … from call site

       at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-6/pkgs/top-level/release-lib.nix:125:14:

          124|   testOnCross = crossSystem: metaPatterns: f: forMatchingSystems metaPatterns
          125|     (system: hydraJob' (f (pkgsForCross crossSystem system)));
             |              ^
          126|

       … while calling anonymous lambda

       at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-6/pkgs/top-level/release-lib.nix:125:6:

          124|   testOnCross = crossSystem: metaPatterns: f: forMatchingSystems metaPatterns
          125|     (system: hydraJob' (f (pkgsForCross crossSystem system)));
             |      ^
          126|

       … from call site

       at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-6/lib/attrsets.nix:558:43:

          557|     f:
          558|     listToAttrs (map (n: nameValuePair n (f n)) names);
             |                                           ^
          559|

       … while evaluating the attribute 'cabal2nix.x86_64-darwin'

       at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-6/lib/attrsets.nix:424:14:

          423|     value:
          424|     { inherit name value; };
             |              ^
          425|

       … while evaluating the attribute 'constituents' of the derivation 'nixpkgs-darwin-23.05pre999999.796f857'

       at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-6/pkgs/stdenv/generic/make-derivation.nix:293:7:

          292|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          293|       name =
             |       ^
          294|         let
```
