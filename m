From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arpack: 3.7.0 -> 3.8.0
Date: Fri, 26 Mar 2021 12:41:11 +0000
Message-ID: <117685.c808184875@nixpkgs.nixlore.dev>
In-Reply-To: <117685@nixpkgs.nixlore.dev>
References: <117685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117685#issuecomment-808184875
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117685` at 3bb50d3f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- julia_1
- julia_10
- octave-jit
- openems
- python38Packages.python-csxcad
- python38Packages.python-openems
- python39Packages.python-csxcad
- python39Packages.python-openems

  6 packages skipped due to time constraints:

- gama
- julia (julia_15)
- librsb
- minc_widgets
- octave
- octavePackages.audio

  2 packages built successfully:

- arpack
- calculix

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/libraries/science/math/arpack/default.nix:16:5:
```
   |
16 |     (fetchpatch {
   |     ^
```
--------

Result of `nixpkgs-review pr 117685` at 447fa514 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- julia_1
- julia_10
- octave-jit
- octavePackages.fem-fenics
- octavePackages.vibes
- octavePackages.vrml

  77 packages skipped due to time constraints:

- gama
- julia (julia_15)
- julia_13
- librsb
- minc_widgets
- octave
- octaveFull
- octavePackages.arduino
- octavePackages.audio
- octavePackages.bim
- ...

  2 packages built successfully:

- arpack
- calculix
