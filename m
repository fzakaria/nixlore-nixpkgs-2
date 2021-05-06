From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave: 1.23.71 -> 1.24.82
Date: Thu, 06 May 2021 09:08:23 +0000
Message-ID: <121894.c833365429@nixpkgs.nixlore.dev>
In-Reply-To: <121894@nixpkgs.nixlore.dev>
References: <121894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121894#issuecomment-833365429
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121894` at 8888b5be run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- brave

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/networking/browsers/brave/default.nix:111:3:
```
    |
111 |   installPhase = ''
    |   ^
```
