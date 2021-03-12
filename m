From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cockatrice: 2.8.0 -> 2.8.1-beta
Date: Fri, 12 Mar 2021 21:20:00 +0000
Message-ID: <116100.c797761798@nixpkgs.nixlore.dev>
In-Reply-To: <116100@nixpkgs.nixlore.dev>
References: <116100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116100#issuecomment-797761798
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116100` at fb3f9b87 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- cockatrice <https://gist.github.com/c1c2345025dae28a3391cc527adda7fe>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/games/cockatrice/default.nix:25:5:
```
   |
25 |     license = lib.licenses.gpl2;
   |     ^
```
--------

Result of `nixpkgs-review pr 116100` at fb3f9b87 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- cockatrice <https://gist.github.com/2cc7d8377fa56e829e63fd583baed68d>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/games/cockatrice/default.nix:25:5:
```
   |
25 |     license = lib.licenses.gpl2;
   |     ^
```
