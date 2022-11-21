From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbeaver: 22.2.2 -> 22.2.4
Date: Mon, 21 Nov 2022 14:32:08 +0000
Message-ID: <198222.c1322150513@nixpkgs.nixlore.dev>
In-Reply-To: <198222@nixpkgs.nixlore.dev>
References: <198222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198222#issuecomment-1322150513
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 198222` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- dbeaver

Different mismatch than the one @marsam commented:
```console
$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/pedrohlc/.cache/nixpkgs-review/pr-198222/build.nix
error: hash mismatch in fixed-output derivation '/nix/store/ndq7wfa42mvl0cjkqidvgsl4sx01zx4l-dbeaver-22.2.4-maven-deps.drv':
         specified: sha256-iLNdHcXC1EqWtWd446F1nqfW1FfVpl8c81+fFj0RCgY=
            got:    sha256-5ap8x01Xlz/sF4A9g9lsNe6lqq4PHNXKyBy+bDPU6Dc=
error: 1 dependencies of derivation '/nix/store/vf11ny3r3jb85631a426gzg478fjbj4a-dbeaver-22.2.4.drv' failed to build
error: 1 dependencies of derivation '/nix/store/j4ig84dyzz2053rm4n4wr5skhz73q3aw-review-shell.drv' failed to build
```
