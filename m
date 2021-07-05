From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yggdrasil: 0.3.16 -> 0.4.0
Date: Mon, 05 Jul 2021 00:10:33 +0000
Message-ID: <129257.c873691932@nixpkgs.nixlore.dev>
In-Reply-To: <129257@nixpkgs.nixlore.dev>
References: <129257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129257#issuecomment-873691932
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129257` at ae6d3294 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- nixos-install-tools
- yggdrasil

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/networking/yggdrasil/default.nix:38:5:
```
   |
38 |     license = licenses.lgpl3;
   |     ^
```
--------

Result of `nixpkgs-review pr 129257` at ae6d3294 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- nixos-install-tools
- yggdrasil

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/networking/yggdrasil/default.nix:38:5:
```
   |
38 |     license = licenses.lgpl3;
   |     ^
```
