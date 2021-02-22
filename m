From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bloop: 1.4.6 -> 1.4.8
Date: Mon, 22 Feb 2021 05:44:31 +0000
Message-ID: <113972.c783101132@nixpkgs.nixlore.dev>
In-Reply-To: <113972@nixpkgs.nixlore.dev>
References: <113972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113972#issuecomment-783101132
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113972` at 6a4bcbba run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- bloop <https://gist.github.com/e98097bd08ac17f3c3490e85b9281ea1>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/build-managers/bloop/default.nix:67:3:
```
   |
67 |   installPhase = ''
   |   ^
```
