From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: install git LFS with --local
Date: Thu, 18 Feb 2021 11:52:20 +0000
Message-ID: <113580.c781290035@nixpkgs.nixlore.dev>
In-Reply-To: <113580@nixpkgs.nixlore.dev>
References: <113580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113580#issuecomment-781290035
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113580` at e51cf7b5 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  11 packages built:

- bundix <https://gist.github.com/02c68c421e72e9920e97edbd3c82d543>
- cabal2nix
- crate2nix <https://gist.github.com/c40de10087ecaab56da8cc0b0b9a8187>
- dep2nix <https://gist.github.com/001ad625bd89dc4adc40e98b7478423c>
- go2nix <https://gist.github.com/151b39466c4f938c3b86e422136656ef>
- haskellPackages.update-nix-fetchgit <https://gist.github.com/9051854b70ced378ca000db5847b61ce>
- nix-prefetch-git <https://gist.github.com/6bc367a83d218191d2abee0e42966690>
- nix-prefetch-scripts <https://gist.github.com/7751bebe6564a97a6cc7b1e910a06b94>
- nix-update-source <https://gist.github.com/ed21e624cd26d8f2afc65214bbc1b4e5>
- update-nix-fetchgit <https://gist.github.com/14aaf73bffb92470e3deb704b9af29f6>
- vgo2nix <https://gist.github.com/ae1ed3df610e0be4fe9dfba79c9406b9>

  2 suggestions:

- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/tools/package-management/nix-prefetch-scripts/default.nix:22:5:
```
   |
22 |     meta = with lib; {
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/package-management/nix-prefetch-scripts/default.nix:13:5:
```
   |
13 |     installPhase = ''
   |     ^
```
