From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Remove empty go vendor deps
Date: Sat, 12 Jun 2021 18:34:33 +0000
Message-ID: <126682.c860092150@nixpkgs.nixlore.dev>
In-Reply-To: <126682@nixpkgs.nixlore.dev>
References: <126682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126682#issuecomment-860092150
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126682` at 4acb93c1 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- bombadillo
- gjo
- kubectl-example

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/networking/browsers/bombadillo/default.nix:26:5:
```
   |
26 |     license = licenses.gpl3;
   |     ^
```
--------

Result of `nixpkgs-review pr 126682` at 4acb93c1 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- bombadillo
- gjo
- kubectl-example

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/networking/browsers/bombadillo/default.nix:26:5:
```
   |
26 |     license = licenses.gpl3;
   |     ^
```
