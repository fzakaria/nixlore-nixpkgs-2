From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gensio: 2.2.7 -> 2.2.8
Date: Sun, 01 Aug 2021 03:31:10 +0000
Message-ID: <132258.c890442153@nixpkgs.nixlore.dev>
In-Reply-To: <132258@nixpkgs.nixlore.dev>
References: <132258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132258#issuecomment-890442153
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132258` at bf3fd5a7 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- gensio
- ser2net

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/gensio/default.nix:35:5:
```
   |
35 |     license = licenses.gpl2;
   |     ^
```
--------

Result of `nixpkgs-review pr 132258` at bf3fd5a7 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- gensio
- ser2net

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/gensio/default.nix:35:5:
```
   |
35 |     license = licenses.gpl2;
   |     ^
```
