From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cockatrice: 2020-08-23-Release-2.7.5 -> 2021-01-26-Release-2.8.0
Date: Fri, 26 Feb 2021 18:24:13 +0000
Message-ID: <114492.c786815845@nixpkgs.nixlore.dev>
In-Reply-To: <114492@nixpkgs.nixlore.dev>
References: <114492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114492#issuecomment-786815845
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114492` at c18c9e0a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- cockatrice <https://gist.github.com/e203538e5667b500cdea0f5774dc54e2>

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

Result of `nixpkgs-review pr 114492` at c18c9e0a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- cockatrice <https://gist.github.com/d2a48747c91b05f6daeaf720393a5004>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/games/cockatrice/default.nix:25:5:
```
   |
25 |     license = lib.licenses.gpl2;
   |     ^
```
