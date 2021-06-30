From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] weidu: init at 247
Date: Wed, 30 Jun 2021 07:59:27 +0000
Message-ID: <128722.c871182611@nixpkgs.nixlore.dev>
In-Reply-To: <128722@nixpkgs.nixlore.dev>
References: <128722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128722#issuecomment-871182611
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 128722` at 3a971a65 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- elkhound
- weidu

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/elkhound/default.nix:29:3:
```
   |
29 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 128722` at 9bf8cea0 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- elkhound
- weidu
