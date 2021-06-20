From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] connman: 1.39 -> 1.40
Date: Sun, 20 Jun 2021 03:15:23 +0000
Message-ID: <127422.c864493312@nixpkgs.nixlore.dev>
In-Reply-To: <127422@nixpkgs.nixlore.dev>
References: <127422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127422#issuecomment-864493312
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 127422` at 55c5775d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages built successfully:

- connman
- connman-gtk
- connman-ncurses
- connmanFull
- connmanMinimal
- connman_dmenu
- nixos-install-tools

--------

Result of `nixpkgs-review pr 127422` at 55c5775d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages built successfully:

- connman
- connman-gtk
- connman-ncurses
- connmanFull
- connmanMinimal
- connman_dmenu
- nixos-install-tools

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/networking/connman/connman.nix:169:5:
```
    |
169 |     license = licenses.gpl2;
    |     ^
```
