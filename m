From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] guile-git and scheme-bytestructures
Date: Sat, 12 Jun 2021 05:03:13 +0000
Message-ID: <126644.c859999589@nixpkgs.nixlore.dev>
In-Reply-To: <126644@nixpkgs.nixlore.dev>
References: <126644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126644#issuecomment-859999589
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126644` at 171ed09d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- guile-git
- scheme-bytestructures

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/scheme-modules/scheme-bytestructures/default.nix:35:5:
```
   |
35 |     license = licenses.gpl3;
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/guile-modules/guile-git/default.nix:43:5:
```
   |
43 |     license = licenses.gpl3;
   |     ^
```
--------

Result of `nixpkgs-review pr 126644` at 4f6518d8 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- guile-git
- scheme-bytestructures
