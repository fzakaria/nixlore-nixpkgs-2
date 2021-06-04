From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fheroes2: init at 0.9.4
Date: Fri, 04 Jun 2021 12:14:24 +0000
Message-ID: <125654.c854659205@nixpkgs.nixlore.dev>
In-Reply-To: <125654@nixpkgs.nixlore.dev>
References: <125654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125654#issuecomment-854659205
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125654` at 052142eb run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- fheroes2

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/games/fheroes2/default.nix:40:5:
```
   |
40 |     license = licenses.gpl2;
   |     ^
```
--------

Result of `nixpkgs-review pr 125654` at 052142eb run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- fheroes2

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/games/fheroes2/default.nix:40:5:
```
   |
40 |     license = licenses.gpl2;
   |     ^
```
