From: "peterbecich" <peterbecich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `haskellPackages`: `aeson_2_2_0_0` broken
Date: Sat, 16 Sep 2023 18:13:25 +0000
Message-ID: <254183.c1722285632@nixpkgs.nixlore.dev>
In-Reply-To: <254183@nixpkgs.nixlore.dev>
References: <254183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254183#issuecomment-1722285632
X-GitHub-Login: peterbecich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both succeed now:
```
nix build github:nixos/nixpkgs/haskell-updates#haskellPackages.aeson_2_2_0_0

nix build github:nixos/nixpkgs/master#haskellPackages.aeson_2_2_0_0
```
