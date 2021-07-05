From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.05] yggdrasil: add 0.4
Date: Mon, 05 Jul 2021 15:56:21 +0000
Message-ID: <129326.c874209072@nixpkgs.nixlore.dev>
In-Reply-To: <129326@nixpkgs.nixlore.dev>
References: <129326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129326#issuecomment-874209072
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129326` at a3991ef9 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- yggdrasil_0_4

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/networking/yggdrasil/0.4.nix:38:5:
```
   |
38 |     license = licenses.lgpl3;
   |     ^
```
--------

Result of `nixpkgs-review pr 129326` at a3991ef9 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- yggdrasil_0_4

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/networking/yggdrasil/0.4.nix:38:5:
```
   |
38 |     license = licenses.lgpl3;
   |     ^
```
