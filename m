From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-provider-hcloud: 1.22.0 -> 1.26.0
Date: Mon, 24 May 2021 10:13:54 +0000
Message-ID: <124243.c846939592@nixpkgs.nixlore.dev>
In-Reply-To: <124243@nixpkgs.nixlore.dev>
References: <124243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124243#issuecomment-846939592
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124243` at 33d5dc3e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- terraform-full
- terraform-providers.hcloud

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/development/go-modules/generic/default.nix:210:5:
```
    |
210 |     checkPhase = args.checkPhase or ''
    |     ^
```
--------

Result of `nixpkgs-review pr 124243` at 33d5dc3e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- terraform-full
- terraform-providers.hcloud

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/development/go-modules/generic/default.nix:210:5:
```
    |
210 |     checkPhase = args.checkPhase or ''
    |     ^
```
