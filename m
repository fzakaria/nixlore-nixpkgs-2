From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lhapdf: allow using different python versions, default to python3
Date: Mon, 07 Jun 2021 07:16:23 +0000
Message-ID: <126044.c855661538@nixpkgs.nixlore.dev>
In-Reply-To: <126044@nixpkgs.nixlore.dev>
References: <126044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126044#issuecomment-855661538
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126044` at 60331927 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- apfelgrid
- applgrid
- xfitter

  1 package skipped due to time constraints:

- herwig

  10 packages built successfully:

- apfel
- fastnlo_toolkit
- lhapdf (python38Packages.lhapdf)
- pythia
- python38Packages.fastnlo_toolkit
- python39Packages.fastnlo_toolkit
- python39Packages.lhapdf
- sacrifice
- sherpa
- thepeg

--------

Result of `nixpkgs-review pr 126044` at 60331927 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- sherpa

  13 packages built successfully:

- apfel
- apfelgrid
- applgrid
- fastnlo_toolkit
- herwig
- lhapdf (python38Packages.lhapdf)
- pythia
- python38Packages.fastnlo_toolkit
- python39Packages.fastnlo_toolkit
- python39Packages.lhapdf
- sacrifice
- thepeg
- xfitter

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/physics/lhapdf/default.nix:27:5:
```
   |
27 |     license     = licenses.gpl2;
   |     ^
```
