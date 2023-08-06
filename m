From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `extra-utils` is not allowed to refer to the following paths `util-linux-2.39-mount`
Date: Sun, 06 Aug 2023 16:50:39 +0000
Message-ID: <243820.c1666918166@nixpkgs.nixlore.dev>
In-Reply-To: <243820@nixpkgs.nixlore.dev>
References: <243820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243820#issuecomment-1666918166
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lheckemann Yes
```
Resolved URL:  git+file:///etc/nixos
Locked URL:    git+file:///etc/nixos
Description:   A Flake of my NixOS machines
Path:          /nix/store/4mly5qmka894sd9ixvh2z595547qvks0-source
Last modified: 2023-08-01 11:20:18
Inputs:
├───darwin: github:lnl7/nix-darwin/d3529322dcaaddf0c50cb277c9c2a355f3a36a3b
│   └───nixpkgs follows input 'expidus-sdk'
├───expidus-sdk: github:ExpidusOS/sdk/95ddd8dd4475a0d36684470a3b11bee0006125df
│   ├───disko: github:nix-community/disko/4015740375676402a2ee6adebc3c30ea625b9a94
│   ├───flake-utils: github:numtide/flake-utils/919d646de7be200f3bf08cb76ae1f09402b6f9b4
│   │   └───systems: github:nix-systems/default/da67096a3b9bf56a91d16901293e51ba5b49a27e
│   ├───home-manager follows input 'home-manager'
│   ├───mobile-nixos: github:NixOS/mobile-nixos/56fc9f9619f305f0865354975a98d22410eed127
│   └───nixpkgs follows input 'nixpkgs'
├───home-manager: github:nix-community/home-manager/07c347bb50994691d7b0095f45ebd8838cf6bc38
├───nixos-unstable: github:NixOS/nixpkgs/66aedfd010204949cb225cf749be08cb13ce1813
├───nixpkgs: github:NixOS/nixpkgs/e9ca92b55bed47696cc7cc25d3f854a1e2e01f86
└───nur: github:nix-community/NUR/c64100ba2b7d6c2831712fc59d3168265f9d93eb
---
error: output '/nix/store/60jfm0i05dnx7dmdcd6m59zvspqqhxvj-extra-utils' is not allowed to refer to the following paths:
         /nix/store/z9d9l57d40537vl2px0zwas26srgnfay-util-linux-2.39-mount
error: 1 dependencies of derivation '/nix/store/4h2q6y8f2jcqsnn1qnb2nmn8vw1yqlaz-stage-1-init.sh.drv' failed to build
error: 1 dependencies of derivation '/nix/store/c881n41cczp1j1zar1mmz3wgxxidlzl3-initrd-linux-6.1.42.drv' failed to build
```
