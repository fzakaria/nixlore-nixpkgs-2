From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnunet: 0.14.1 -> 0.15.0
Date: Tue, 10 Aug 2021 14:57:41 +0000
Message-ID: <133327.c896101227@nixpkgs.nixlore.dev>
In-Reply-To: <133327@nixpkgs.nixlore.dev>
References: <133327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133327#issuecomment-896101227
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133327` at 2276a630 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- gnunet
- gnunet-gtk
- taler-exchange
- taler-merchant

--------

Result of `nixpkgs-review pr 133327` at 2276a630 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- gnunet
- gnunet-gtk
- taler-exchange
- taler-merchant

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/applications/networking/p2p/gnunet/default.nix:45:3:
```
   |
45 |   checkPhase = ''
   |   ^
```
