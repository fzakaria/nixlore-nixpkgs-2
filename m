From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] solvespace: 2.3-20190501 -> 3.0.rc2
Date: Wed, 24 Feb 2021 18:46:56 +0000
Message-ID: <114264.c785293149@nixpkgs.nixlore.dev>
In-Reply-To: <114264@nixpkgs.nixlore.dev>
References: <114264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114264#issuecomment-785293149
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114264` at c1dcadc9 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- solvespace <https://gist.github.com/d2bcf7b8b7aed6156c5563cc1a518fb3>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/graphics/solvespace/default.nix:45:5:
```
   |
45 |     license = licenses.gpl3;
   |     ^
```
--------

Result of `nixpkgs-review pr 114264` at c1dcadc9 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- solvespace <https://gist.github.com/fdac5cc60ac3506afa8ff6b9441b21a3>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/graphics/solvespace/default.nix:45:5:
```
   |
45 |     license = licenses.gpl3;
   |     ^
```
