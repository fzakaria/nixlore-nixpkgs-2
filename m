From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nxpmicro-mfgtools: add udev rules
Date: Fri, 19 Feb 2021 13:15:39 +0000
Message-ID: <113682.c782067136@nixpkgs.nixlore.dev>
In-Reply-To: <113682@nixpkgs.nixlore.dev>
References: <113682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113682#issuecomment-782067136
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113682` at e2205e67 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- nxpmicro-mfgtools <https://gist.github.com/1ff9fd169c89abd787309a0f4e76794a>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/misc/nxpmicro-mfgtools/default.nix:28:3:
```
   |
28 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 113682` at e2205e67 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- nxpmicro-mfgtools <https://gist.github.com/7a2db87d8a5b728c8320ca0e81ae4337>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/misc/nxpmicro-mfgtools/default.nix:28:3:
```
   |
28 |   installPhase = ''
   |   ^
```
