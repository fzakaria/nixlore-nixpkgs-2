From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pax-utils: 1.2.8 -> 1.2.9
Date: Fri, 26 Mar 2021 00:49:51 +0000
Message-ID: <117636.c807845130@nixpkgs.nixlore.dev>
In-Reply-To: <117636@nixpkgs.nixlore.dev>
References: <117636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117636#issuecomment-807845130
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117636` at 5e8d7a98 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- pax-utils

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/pax-utils/default.nix:23:5:
```
   |
23 |     license = licenses.gpl2;
   |     ^
```
--------

Result of `nixpkgs-review pr 117636` at 5e8d7a98 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- pax-utils

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/pax-utils/default.nix:23:5:
```
   |
23 |     license = licenses.gpl2;
   |     ^
```
