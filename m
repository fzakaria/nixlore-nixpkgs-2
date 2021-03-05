From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curaengine_stable: fixup build on i686
Date: Fri, 05 Mar 2021 12:13:45 +0000
Message-ID: <115181.c791381714@nixpkgs.nixlore.dev>
In-Reply-To: <115181@nixpkgs.nixlore.dev>
References: <115181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115181#issuecomment-791381714
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115181` at 5fc38831 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- cura_stable <https://gist.github.com/76255c70500f341b273c8991fdef42fa>
- curaengine_stable <https://gist.github.com/1e44eb94c67208a6413764cc6c371cdd>

  3 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/misc/curaengine/stable.nix:24:3:
```
   |
24 |   meta = with lib; {
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/misc/curaengine/stable.nix:19:3:
```
   |
19 |   installPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`agpl3` is a deprecated license, check if project uses `agpl3Plus` or `agpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/misc/curaengine/stable.nix:27:5:
```
   |
27 |     license = licenses.agpl3;
   |     ^
```
--------

Result of `nixpkgs-review pr 115181` at 5fc38831 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- cura_stable <https://gist.github.com/d922b1e6f4beb35a6ce72c7fc8095496>
- curaengine_stable <https://gist.github.com/92fef2a2fa3db5bf0e25183ea6145b8a>

  3 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/misc/curaengine/stable.nix:24:3:
```
   |
24 |   meta = with lib; {
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/misc/curaengine/stable.nix:19:3:
```
   |
19 |   installPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`agpl3` is a deprecated license, check if project uses `agpl3Plus` or `agpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/misc/curaengine/stable.nix:27:5:
```
   |
27 |     license = licenses.agpl3;
   |     ^
```
