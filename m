From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sage: 9.3rc4 -> 9.3
Date: Tue, 11 May 2021 16:17:30 +0000
Message-ID: <122592.c838771827@nixpkgs.nixlore.dev>
In-Reply-To: <122592@nixpkgs.nixlore.dev>
References: <122592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122592#issuecomment-838771827
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122592` at ee7c058d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- polymake

  3 packages skipped due to time constraints:

- giac
- giac-with-xcas
- python39Packages.fpylll

  16 packages built successfully:

- eclib
- gap
- gap-full
- gap-minimal
- lcalc
- pari
- pynac
- python38Packages.cypari2
- python38Packages.cysignals
- python38Packages.fpylll
- python38Packages.pplpy
- python39Packages.cypari2
- python39Packages.cysignals
- python39Packages.pplpy
- singular
- sympow

--------

Result of `nixpkgs-review pr 122592` at ee7c058d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages skipped due to time constraints:

- giac
- giac-with-xcas
- polymake
- python38Packages.pplpy
- sage
- sageWithDoc

  17 packages built successfully:

- eclib
- gap
- gap-full
- gap-minimal
- gp2c
- lcalc
- pari
- pynac
- python38Packages.cypari2
- python38Packages.cysignals
- python38Packages.fpylll
- python39Packages.cypari2
- python39Packages.cysignals
- python39Packages.fpylll
- python39Packages.pplpy
- singular
- sympow

  7 suggestions:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/applications/science/math/pari/default.nix:3:3:
```
  |
3 | , fetchpatch
  |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/science/math/gap/default.nix:157:5:
```
    |
157 |     license = licenses.gpl2;
    |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/science/math/singular/default.nix:146:3:
```
    |
146 |   installPhase = ''
    |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/science/math/pynac/default.nix:87:5:
```
   |
87 |     license = licenses.gpl3;
   |     ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/applications/science/math/gap/default.nix:4:3:
```
  |
4 | , fetchpatch
  |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/applications/science/math/singular/default.nix:140:3:
```
    |
140 |   buildPhase = ''
    |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/science/math/singular/default.nix:210:5:
```
    |
210 |     license = licenses.gpl3; # Or GPLv2 at your option - but not GPLv4
    |     ^
```
