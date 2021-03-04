From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbonsai: init at 1.0.0
Date: Thu, 04 Mar 2021 11:01:07 +0000
Message-ID: <115062.c790529625@nixpkgs.nixlore.dev>
In-Reply-To: <115062@nixpkgs.nixlore.dev>
References: <115062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115062#issuecomment-790529625
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115062` at 78afd084 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- cbonsai <https://gist.github.com/fe7ef9d02a0c08e28d09ca9e2f8d5a98>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/games/cbonsai/default.nix:18:5:
```
   |
18 |     license     = with licenses; [ gpl3 ];
   |     ^
```
--------

Result of `nixpkgs-review pr 115062` at 78afd084 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- cbonsai <https://gist.github.com/629ea7811093f1888d431a0465b7d3f8>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/games/cbonsai/default.nix:18:5:
```
   |
18 |     license     = with licenses; [ gpl3 ];
   |     ^
```
