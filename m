From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appgate-sdp: add missing xdg-utils
Date: Tue, 06 Apr 2021 17:24:48 +0000
Message-ID: <118676.c814296398@nixpkgs.nixlore.dev>
In-Reply-To: <118676@nixpkgs.nixlore.dev>
References: <118676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118676#issuecomment-814296398
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118676` at f1b7ee84 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- appgate-sdp

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/networking/appgate-sdp/default.nix:125:3:
```
    |
125 |   installPhase = ''
    |   ^
```
--------

Result of `nixpkgs-review pr 118676` at f1b7ee84 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- appgate-sdp
