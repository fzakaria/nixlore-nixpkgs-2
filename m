From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] muzika: unstable-2023-06-07 -> unstable-2023-11-07
Date: Thu, 23 Nov 2023 16:42:51 +0000
Message-ID: <237537.c1824712467@nixpkgs.nixlore.dev>
In-Reply-To: <237537@nixpkgs.nixlore.dev>
References: <237537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237537#issuecomment-1824712467
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somehow I'm getting a strange error while trying to build it

```
error:
       … while calling the 'derivationStrict' builtin

         at /builtin/derivation.nix:9:12: (source not available)

       … while evaluating derivation 'muzika-unstable-2023-06-07'
         whose name attribute is located at /nix/store/9vwf5jm3pszbxz55nv8ail3xp25c42l3-source/pkgs/stdenv/generic/make-derivation.nix:348:7

       … while evaluating attribute 'nativeBuildInputs' of derivation 'muzika-unstable-2023-06-07'

         at /nix/store/9vwf5jm3pszbxz55nv8ail3xp25c42l3-source/pkgs/stdenv/generic/make-derivation.nix:392:7:

          391|       depsBuildBuild              = elemAt (elemAt dependencies 0) 0;
          392|       nativeBuildInputs           = elemAt (elemAt dependencies 0) 1;
             |       ^
          393|       depsBuildTarget             = elemAt (elemAt dependencies 0) 2;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: error parsing derivation '/nix/store/87r547pjkig1s6sl2q4k1v3kncx4z2rc-nix-prefetch-git.drv': error: expected string 'D', got ''
```
might belong to fetching yarn deps, @Stunkymonkey do you have a clue?
