From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodelife: 0.9.0.129 -> 0.9.8.143
Date: Tue, 27 Apr 2021 17:53:06 +0000
Message-ID: <120902.c827797548@nixpkgs.nixlore.dev>
In-Reply-To: <120902@nixpkgs.nixlore.dev>
References: <120902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120902#issuecomment-827797548
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120902` at c745717e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- kodelife

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/graphics/kodelife/default.nix:35:3:
```
   |
35 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 120902` at c5e8b048 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- kodelife
