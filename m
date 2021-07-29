From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipset: 7.11 -> 7.14
Date: Thu, 29 Jul 2021 23:04:06 +0000
Message-ID: <132006.c889515068@nixpkgs.nixlore.dev>
In-Reply-To: <132006@nixpkgs.nixlore.dev>
References: <132006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132006#issuecomment-889515068
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132006` at 06a13f73 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- ferm
- firehol
- ipset
- k3s
- shorewall

--------

Result of `nixpkgs-review pr 132006` at 06a13f73 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- ferm
- firehol
- ipset
- k3s
- shorewall

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/ipset/default.nix:20:5:
```
   |
20 |     license = licenses.gpl2;
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/os-specific/linux/ipset/default.nix:17:3:
```
   |
17 |   meta = with lib; {
   |   ^
```
