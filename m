From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hplip: hardcode ppdc path to fix #44230 and add -n to gzip to improve reproducibility
Date: Wed, 30 Jun 2021 22:21:05 +0000
Message-ID: <128812.c871764889@nixpkgs.nixlore.dev>
In-Reply-To: <128812@nixpkgs.nixlore.dev>
References: <128812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128812#issuecomment-871764889
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 128812` at 0e087952 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

Result of `nixpkgs-review pr 128812` at 9e3424ae run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
