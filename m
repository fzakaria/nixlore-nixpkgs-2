From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rainloop: 1.14.0 -> 1.16.0
Date: Fri, 11 Jun 2021 09:03:23 +0000
Message-ID: <126571.c859406569@nixpkgs.nixlore.dev>
In-Reply-To: <126571@nixpkgs.nixlore.dev>
References: <126571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126571#issuecomment-859406569
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126571` at e819542f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- rainloop-community
- rainloop-standard

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/rainloop/default.nix:32:7:
```
   |
32 |       installPhase = ''
   |       ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`agpl3` is a deprecated license, please check if project uses `agpl3Plus` or `agpl3Only` and change `meta.license` accordingly.

Near pkgs/servers/rainloop/default.nix:45:9:
```
   |
45 |         license = with licenses; if edition == "" then unfree else agpl3;
   |         ^
```
--------

Result of `nixpkgs-review pr 126571` at e819542f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- rainloop-community
- rainloop-standard

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/rainloop/default.nix:32:7:
```
   |
32 |       installPhase = ''
   |       ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`agpl3` is a deprecated license, please check if project uses `agpl3Plus` or `agpl3Only` and change `meta.license` accordingly.

Near pkgs/servers/rainloop/default.nix:45:9:
```
   |
45 |         license = with licenses; if edition == "" then unfree else agpl3;
   |         ^
```
