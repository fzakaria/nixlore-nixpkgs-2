From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave: 1.20.110 -> 1.21.73
Date: Thu, 04 Mar 2021 04:19:56 +0000
Message-ID: <115029.c790277829@nixpkgs.nixlore.dev>
In-Reply-To: <115029@nixpkgs.nixlore.dev>
References: <115029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115029#issuecomment-790277829
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115029` at fcd759da run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- brave <https://gist.github.com/7a1d74c00e3bdbae193e8ad66b6cff2d>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/networking/browsers/brave/default.nix:111:3:
```
    |
111 |   installPhase = ''
    |   ^
```
