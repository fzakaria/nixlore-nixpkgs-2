From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hplipWithPlugin: correct arch name for the plugin file on aarch64
Date: Sat, 15 May 2021 10:42:08 +0000
Message-ID: <123086.c841637960@nixpkgs.nixlore.dev>
In-Reply-To: <123086@nixpkgs.nixlore.dev>
References: <123086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123086#issuecomment-841637960
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123086` at 5153e0e4 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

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
