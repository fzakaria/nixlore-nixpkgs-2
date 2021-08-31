From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obinskit: 1.1.4 -> 1.1.8
Date: Tue, 31 Aug 2021 04:29:05 +0000
Message-ID: <136183.c908889714@nixpkgs.nixlore.dev>
In-Reply-To: <136183@nixpkgs.nixlore.dev>
References: <136183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136183#issuecomment-908889714
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 136183` at 11cd049a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- obinskit

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/misc/obinskit/default.nix:40:3:
```
   |
40 |   installPhase = ''
   |   ^
```
