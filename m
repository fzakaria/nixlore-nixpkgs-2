From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metasploit: 6.0.44 -> 6.0.45
Date: Thu, 20 May 2021 22:08:18 +0000
Message-ID: <123836.c845513126@nixpkgs.nixlore.dev>
In-Reply-To: <123836@nixpkgs.nixlore.dev>
References: <123836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123836#issuecomment-845513126
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123836` at 5adcf1f4 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- metasploit

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/security/metasploit/default.nix:24:3:
```
   |
24 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 123836` at 5adcf1f4 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- metasploit

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/security/metasploit/default.nix:24:3:
```
   |
24 |   installPhase = ''
   |   ^
```
