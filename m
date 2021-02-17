From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metabase: 0.37.8 -> 0.38.0
Date: Wed, 17 Feb 2021 16:13:32 +0000
Message-ID: <113411.c780668662@nixpkgs.nixlore.dev>
In-Reply-To: <113411@nixpkgs.nixlore.dev>
References: <113411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113411#issuecomment-780668662
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113411` at 1ba30cfc run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- metabase <https://gist.github.com/da0e6c7907ee33ce25940ed934043e07>

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/metabase/default.nix:16:3:
```
   |
16 |   installPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`agpl3` is a deprecated license, check if project uses `agpl3Plus` or `agpl3Only` and change `meta.license` accordingly.

Near pkgs/servers/metabase/default.nix:23:5:
```
   |
23 |     license     = licenses.agpl3;
   |     ^
```
--------

Result of `nixpkgs-review pr 113411` at 1ba30cfc run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- metabase <https://gist.github.com/146564cd878a032e0d74d8ed09de84fb>

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/metabase/default.nix:16:3:
```
   |
16 |   installPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`agpl3` is a deprecated license, check if project uses `agpl3Plus` or `agpl3Only` and change `meta.license` accordingly.

Near pkgs/servers/metabase/default.nix:23:5:
```
   |
23 |     license     = licenses.agpl3;
   |     ^
```
