From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zotero: 5.0.89 -> 5.0.95
Date: Mon, 22 Feb 2021 01:16:22 +0000
Message-ID: <113964.c782976614@nixpkgs.nixlore.dev>
In-Reply-To: <113964@nixpkgs.nixlore.dev>
References: <113964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113964#issuecomment-782976614
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113964` at 328019b9 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- zotero <https://gist.github.com/4f63e56782b092f495acac4b31e75c9e>

  4 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/office/zotero/default.nix:141:3:
```
    |
141 |   meta = with lib; {
    |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/office/zotero/default.nix:106:3:
```
    |
106 |   installPhase =
    |   ^
```
- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/applications/office/zotero/default.nix:89:3:
```
   |
89 |   patchPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`agpl3` is a deprecated license, check if project uses `agpl3Plus` or `agpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/office/zotero/default.nix:144:5:
```
    |
144 |     license = licenses.agpl3;
    |     ^
```
--------

Result of `nixpkgs-review pr 113964` at 328019b9 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- zotero <https://gist.github.com/85408d1dc9da999b45b76fb9bf7908c7>

  4 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/office/zotero/default.nix:141:3:
```
    |
141 |   meta = with lib; {
    |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/office/zotero/default.nix:106:3:
```
    |
106 |   installPhase =
    |   ^
```
- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/applications/office/zotero/default.nix:89:3:
```
   |
89 |   patchPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`agpl3` is a deprecated license, check if project uses `agpl3Plus` or `agpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/office/zotero/default.nix:144:5:
```
    |
144 |     license = licenses.agpl3;
    |     ^
```
