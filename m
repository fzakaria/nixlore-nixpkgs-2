From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipset: 7.14 -> 7.15
Date: Fri, 06 Aug 2021 01:52:33 +0000
Message-ID: <132839.c893943907@nixpkgs.nixlore.dev>
In-Reply-To: <132839@nixpkgs.nixlore.dev>
References: <132839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132839#issuecomment-893943907
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132839` at 7f925d50 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- ferm
- firehol
- ipset
- k3s
- shorewall

--------

Result of `nixpkgs-review pr 132839` at 7f925d50 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
