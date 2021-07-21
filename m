From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus-engines.table-others: 1.3.11 -> 1.3.12
Date: Wed, 21 Jul 2021 22:37:13 +0000
Message-ID: <130900.c884542780@nixpkgs.nixlore.dev>
In-Reply-To: <130900@nixpkgs.nixlore.dev>
References: <130900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130900#issuecomment-884542780
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130900` at 4cdb8dc1 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- ibus-engines.table-others

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/inputmethods/ibus-engines/ibus-table-others/default.nix:27:5:
```
   |
27 |     license      = licenses.gpl3;
   |     ^
```
--------

Result of `nixpkgs-review pr 130900` at 4cdb8dc1 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- ibus-engines.table-others
