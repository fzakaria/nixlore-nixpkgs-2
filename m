From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeciv: 2.6.3 -> 2.6.4
Date: Wed, 28 Apr 2021 08:24:42 +0000
Message-ID: <120990.c828257378@nixpkgs.nixlore.dev>
In-Reply-To: <120990@nixpkgs.nixlore.dev>
References: <120990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120990#issuecomment-828257378
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120990` at 852dbbcf run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- freeciv
- freeciv_gtk
- freeciv_qt

--------

Result of `nixpkgs-review pr 120990` at 852dbbcf run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- freeciv
- freeciv_gtk
- freeciv_qt

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/games/freeciv/default.nix:66:5:
```
   |
66 |     license = licenses.gpl2;
   |     ^
```
