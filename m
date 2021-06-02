From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] f2c: init at 20200916
Date: Wed, 02 Jun 2021 11:56:21 +0000
Message-ID: <125360.c852965047@nixpkgs.nixlore.dev>
In-Reply-To: <125360@nixpkgs.nixlore.dev>
References: <125360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125360#issuecomment-852965047
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125360` at aa9ad90a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- f2c

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/f2c/default.nix:14:3:
```
   |
14 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 125360` at a32d4e1e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- f2c
