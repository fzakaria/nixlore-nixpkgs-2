From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gifski: 1.4.0 -> 1.4.3
Date: Wed, 28 Apr 2021 11:34:51 +0000
Message-ID: <121004.c828381932@nixpkgs.nixlore.dev>
In-Reply-To: <121004@nixpkgs.nixlore.dev>
References: <121004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121004#issuecomment-828381932
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121004` at eaf642c3 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- gifski
- peek

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`agpl3` is a deprecated license, please check if project uses `agpl3Plus` or `agpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/graphics/gifski/default.nix:21:5:
```
   |
21 |     license = licenses.agpl3;
   |     ^
```
--------

Result of `nixpkgs-review pr 121004` at eaf642c3 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- gifski
- peek

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`agpl3` is a deprecated license, please check if project uses `agpl3Plus` or `agpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/graphics/gifski/default.nix:21:5:
```
   |
21 |     license = licenses.agpl3;
   |     ^
```
