From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cheat: 4.2.1 -> 4.2.2
Date: Mon, 14 Jun 2021 23:14:02 +0000
Message-ID: <126865.c861052748@nixpkgs.nixlore.dev>
In-Reply-To: <126865@nixpkgs.nixlore.dev>
References: <126865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126865#issuecomment-861052748
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126865` at fc338889 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- cheat

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/misc/cheat/default.nix:31:5:
```
   |
31 |     license = with licenses; [ gpl3 mit ];
   |     ^
```
--------

Result of `nixpkgs-review pr 126865` at fc338889 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- cheat

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/misc/cheat/default.nix:31:5:
```
   |
31 |     license = with licenses; [ gpl3 mit ];
   |     ^
```
