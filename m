From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] choose: 1.3.2 -> 1.3.3
Date: Wed, 28 Jul 2021 03:36:27 +0000
Message-ID: <131764.c887983872@nixpkgs.nixlore.dev>
In-Reply-To: <131764@nixpkgs.nixlore.dev>
References: <131764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131764#issuecomment-887983872
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131764` at 56665c1f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- choose

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/text/choose/default.nix:22:5:
```
   |
22 |     license = licenses.gpl3;
   |     ^
```
--------

Result of `nixpkgs-review pr 131764` at 56665c1f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- choose

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/text/choose/default.nix:22:5:
```
   |
22 |     license = licenses.gpl3;
   |     ^
```
