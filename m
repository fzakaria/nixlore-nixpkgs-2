From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exploitdb: update 2021-07-15 -> 2021-07-17
Date: Sat, 17 Jul 2021 11:59:55 +0000
Message-ID: <130444.c881887147@nixpkgs.nixlore.dev>
In-Reply-To: <130444@nixpkgs.nixlore.dev>
References: <130444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130444#issuecomment-881887147
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130444` at d268ae1f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- exploitdb

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/security/exploitdb/default.nix:14:3:
```
   |
14 |   installPhase = ''
   |   ^
```
