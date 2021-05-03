From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] turbo-geth 2021.02.01 -> 2021.04.05
Date: Mon, 03 May 2021 21:29:14 +0000
Message-ID: <121621.c831547574@nixpkgs.nixlore.dev>
In-Reply-To: <121621@nixpkgs.nixlore.dev>
References: <121621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121621#issuecomment-831547574
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121621` at 65775218 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- turbo-geth

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/blockchains/turbo-geth.nix:27:5:
```
   |
27 |     license = with licenses; [ lgpl3 gpl3 ];
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/blockchains/turbo-geth.nix:27:5:
```
   |
27 |     license = with licenses; [ lgpl3 gpl3 ];
   |     ^
```
--------

Result of `nixpkgs-review pr 121621` at 65775218 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- turbo-geth

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/blockchains/turbo-geth.nix:27:5:
```
   |
27 |     license = with licenses; [ lgpl3 gpl3 ];
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/blockchains/turbo-geth.nix:27:5:
```
   |
27 |     license = with licenses; [ lgpl3 gpl3 ];
   |     ^
```
