From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adguardhome: 0.105.2 -> 0.106.3
Date: Tue, 08 Jun 2021 21:48:41 +0000
Message-ID: <126267.c857189384@nixpkgs.nixlore.dev>
In-Reply-To: <126267@nixpkgs.nixlore.dev>
References: <126267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126267#issuecomment-857189384
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126267` at 4215a4d2 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- adguardhome

  3 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/adguardhome/default.nix:12:3:
```
   |
12 |   installPhase = ''
   |   ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/servers/adguardhome/default.nix:4:3:
```
  |
4 |   name = "adguardhome";
  |   ^
```
Near pkgs/servers/adguardhome/default.nix:5:3:
```
  |
5 |   version = "0.106.3";
  |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/servers/adguardhome/default.nix:21:5:
```
   |
21 |     license = licenses.gpl3;
   |     ^
```
--------

Result of `nixpkgs-review pr 126267` at 4215a4d2 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- adguardhome

  3 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/servers/adguardhome/default.nix:21:5:
```
   |
21 |     license = licenses.gpl3;
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/adguardhome/default.nix:12:3:
```
   |
12 |   installPhase = ''
   |   ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/servers/adguardhome/default.nix:4:3:
```
  |
4 |   name = "adguardhome";
  |   ^
```
Near pkgs/servers/adguardhome/default.nix:5:3:
```
  |
5 |   version = "0.106.3";
  |   ^
```
