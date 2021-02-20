From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gomuks: 0.2.2 -> 0.2.3
Date: Sat, 20 Feb 2021 10:58:26 +0000
Message-ID: <113760.c782606347@nixpkgs.nixlore.dev>
In-Reply-To: <113760@nixpkgs.nixlore.dev>
References: <113760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113760#issuecomment-782606347
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113760` at 830a5fc7 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- gomuks <https://gist.github.com/3fbe0be674fc40bfa4b7af149fbe4272>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/networking/instant-messengers/gomuks/default.nix:57:5:
```
   |
57 |     license = licenses.gpl3;
   |     ^
```
--------

Result of `nixpkgs-review pr 113760` at 830a5fc7 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- gomuks <https://gist.github.com/66182b13909dd84e82c19f0c46ec463a>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/networking/instant-messengers/gomuks/default.nix:57:5:
```
   |
57 |     license = licenses.gpl3;
   |     ^
```
