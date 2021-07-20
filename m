From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yoda: apply patch to fix a minor bug in yodascale
Date: Tue, 20 Jul 2021 04:54:03 +0000
Message-ID: <130701.c883051779@nixpkgs.nixlore.dev>
In-Reply-To: <130701@nixpkgs.nixlore.dev>
References: <130701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130701#issuecomment-883051779
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130701` at 1fa595db run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages skipped due to time constraints:

- herwig
- python39Packages.rivet
- sherpa

  9 packages built successfully:

- fastnlo_toolkit
- professor
- python38Packages.fastnlo_toolkit
- rivet (python38Packages.rivet)
- yoda (python38Packages.yoda)
- python39Packages.fastnlo_toolkit
- python39Packages.yoda
- thepeg
- yoda-with-root

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/physics/yoda/default.nix:63:5:
```
   |
63 |     license     = lib.licenses.gpl3;
   |     ^
```
--------

Result of `nixpkgs-review pr 130701` at 1fa595db run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages skipped due to time constraints:

- herwig
- python39Packages.rivet
- sherpa

  9 packages built successfully:

- fastnlo_toolkit
- professor
- python38Packages.fastnlo_toolkit
- rivet (python38Packages.rivet)
- yoda (python38Packages.yoda)
- python39Packages.fastnlo_toolkit
- python39Packages.yoda
- thepeg
- yoda-with-root
