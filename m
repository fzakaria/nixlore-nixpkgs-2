From: "SichangHe" <SichangHe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: exa failed to build on macOS; problem probably with unicode-collaction
Date: Fri, 14 Oct 2022 11:07:37 +0000
Message-ID: <193092.c1278859947@nixpkgs.nixlore.dev>
In-Reply-To: <193092@nixpkgs.nixlore.dev>
References: <193092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193092#issuecomment-1278859947
X-GitHub-Login: SichangHe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The full logs.

```shell
❯ nix log /nix/store/cij37i59abv46pfmdmvw2f47vzmgd4ib-exa-0.10.1.drv
error: experimental Nix feature 'nix-command' is disabled; use '--extra-experimental-features nix-command' to override
❯ nix log --extra-experimental-features nix-command /nix/store/cij37i59abv46pfmdmvw2f47vzmgd4ib-exa-0.10.1.drv
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/6daishg6v037xjiv9zcigkhik97vjds7-source
source root is source
Executing cargoSetupPostUnpackHook
unpacking source archive /nix/store/9c24cvbz62f95mif927z595g4aacvz17-exa-0.10.1-vendor.tar.gz
tar: /nix/store/9c24cvbz62f95mif927z595g4aacvz17-exa-0.10.1-vendor.tar.gz: Cannot open: No such file or directory
tar: Error is not recoverable: exiting now
do not know how to unpack source archive /nix/store/9c24cvbz62f95mif927z595g4aacvz17-exa-0.10.1-vendor.tar.gz
```
