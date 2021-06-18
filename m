From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] connman: 1.39 -> 1.40
Date: Fri, 18 Jun 2021 19:12:55 +0000
Message-ID: <127387.c864227504@nixpkgs.nixlore.dev>
In-Reply-To: <127387@nixpkgs.nixlore.dev>
References: <127387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127387#issuecomment-864227504
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 127387` at 12bc6bff run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages built successfully:

- connman
- connman-gtk
- connman-ncurses
- connmanFull
- connmanMinimal
- connman_dmenu
- nixos-install-tools

--------

Result of `nixpkgs-review pr 127387` at 12bc6bff run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
