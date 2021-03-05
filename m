From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wire-desktop: linux 3.21.2936 -> 3.22.2937
Date: Fri, 05 Mar 2021 11:53:34 +0000
Message-ID: <115180.c791372174@nixpkgs.nixlore.dev>
In-Reply-To: <115180@nixpkgs.nixlore.dev>
References: <115180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115180#issuecomment-791372174
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115180` at dd4b13bc run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- wire-desktop <https://gist.github.com/93aa7e570f17e16ddc2a8b127b0ef3d1>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/networking/instant-messengers/wire-desktop/default.nix:100:5:
```
    |
100 |     installPhase = ''
    |     ^
```
