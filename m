From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-21.05] hplip: hardcode ppdc path to fix #44230 and add -n to gzip to improve reproducibility
Date: Sat, 24 Jul 2021 02:21:26 +0000
Message-ID: <131200.c885987402@nixpkgs.nixlore.dev>
In-Reply-To: <131200@nixpkgs.nixlore.dev>
References: <131200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131200#issuecomment-885987402
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131200` at 91469eef run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- hplip
- hplipWithPlugin

  1 suggestion:

- warning: unused-argument

Unused argument: `coreutils`.
Near pkgs/misc/drivers/hplip/default.nix:6:9:
```
  |
6 | , bash, coreutils, util-linux
  |         ^
```
--------

Result of `nixpkgs-review pr 131200` at 91469eef run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- hplip
- hplipWithPlugin

  1 suggestion:

- warning: unused-argument

Unused argument: `coreutils`.
Near pkgs/misc/drivers/hplip/default.nix:6:9:
```
  |
6 | , bash, coreutils, util-linux
  |         ^
```
