From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxpanel: 0.10.0 -> 0.10.1
Date: Sun, 07 Feb 2021 17:45:20 +0000
Message-ID: <112316.c774717155@nixpkgs.nixlore.dev>
In-Reply-To: <112316@nixpkgs.nixlore.dev>
References: <112316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112316#issuecomment-774717155
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112316` at c295a1f4 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- lxpanel <https://gist.github.com/1d3aef9ab3145771b2f42b5621cccea1>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/desktops/lxde/core/lxpanel/default.nix:31:5:
```
   |
31 |     license = lib.licenses.gpl2;
   |     ^
```
