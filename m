From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amdvlk: 2021.Q2.2 -> 2021.Q2.4
Date: Mon, 07 Jun 2021 15:16:10 +0000
Message-ID: <126078.c856023463@nixpkgs.nixlore.dev>
In-Reply-To: <126078@nixpkgs.nixlore.dev>
References: <126078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126078#issuecomment-856023463
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126078` at ac0e9cbb run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages skipped due to time constraints:

- amdvlk
- driversi686Linux.amdvlk

  1 package built successfully:

- nixos-install-tools

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/libraries/amdvlk/default.nix:71:3:
```
   |
71 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 126078` at ac0e9cbb run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- nixos-install-tools
