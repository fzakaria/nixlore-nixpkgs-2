From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liblinear: 2.42 -> 2.43
Date: Fri, 26 Feb 2021 17:31:54 +0000
Message-ID: <114481.c786787433@nixpkgs.nixlore.dev>
In-Reply-To: <114481@nixpkgs.nixlore.dev>
References: <114481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114481#issuecomment-786787433
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114481` at 0f89a3c3 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages built:

- crowbar <https://gist.github.com/f3566dcd67e24fc6e154b6afa76eb271>
- gnome3.gnome-nettool <https://gist.github.com/e6308ccbacf641ce0a5cfe44c3f336a0>
- liblinear <https://gist.github.com/061537253df42767f460d6479809f1ec>
- nmap <https://gist.github.com/482299a356ddfd6834e201bd8121ee3a>
- nmap-graphical <https://gist.github.com/ca5fe27a6ae602d76e63e34e30102925>
- rmount <https://gist.github.com/2a2a8d2c858ef4431d19f8a5ee335b55>
- rustscan <https://gist.github.com/407a38d4e7d2604bade7aa807d1f8bfa>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/libraries/liblinear/default.nix:28:3:
```
   |
28 |   installPhase = ''
   |   ^
```
