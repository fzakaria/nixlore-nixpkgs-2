From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zncModules.clientbuffer: 2020-04-24 -> 2021-05-30
Date: Sun, 29 Aug 2021 17:45:35 +0000
Message-ID: <136106.c907836916@nixpkgs.nixlore.dev>
In-Reply-To: <136106@nixpkgs.nixlore.dev>
References: <136106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136106#issuecomment-907836916
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 136106` at a5c744a6 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- zncModules.clientbuffer

  4 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/networking/znc/modules.nix:10:12:
```
   |
10 |     inherit installPhase;
   |            ^
```
- warning: unused-argument

Unused argument: `pname`.
Near pkgs/applications/networking/znc/modules.nix:5:5:
```
  |
5 |     pname, src, module_name,
  |     ^
```
- warning: unused-argument

Unused argument: `src`.
Near pkgs/applications/networking/znc/modules.nix:5:12:
```
  |
5 |     pname, src, module_name,
  |            ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/applications/networking/znc/modules.nix:9:12:
```
  |
9 |     inherit buildPhase;
  |            ^
```
