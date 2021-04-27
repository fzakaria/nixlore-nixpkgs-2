From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] irqbalance: 1.7.0 -> 1.8.0
Date: Tue, 27 Apr 2021 05:20:33 +0000
Message-ID: <120808.c827319984@nixpkgs.nixlore.dev>
In-Reply-To: <120808@nixpkgs.nixlore.dev>
References: <120808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120808#issuecomment-827319984
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120808` at 87b899d9 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- irqbalance

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/os-specific/linux/irqbalance/default.nix:29:3:
```
   |
29 |   meta = {
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/irqbalance/default.nix:32:5:
```
   |
32 |     license = lib.licenses.gpl2;
   |     ^
```
--------

Result of `nixpkgs-review pr 120808` at 87b899d9 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- irqbalance
