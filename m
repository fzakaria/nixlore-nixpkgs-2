From: "greizgh" <greizgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/seafile: init service
Date: Thu, 20 May 2021 20:18:04 +0000
Message-ID: <119719.c845448465@nixpkgs.nixlore.dev>
In-Reply-To: <119719@nixpkgs.nixlore.dev>
References: <119719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119719#issuecomment-845448465
X-GitHub-Login: greizgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @greizgh still no luck:
>
> ```
> $ sudo nixos-container create seafile --nixos-path ~/src/seafile-nixpkgs --config-file ./container.nix
> host IP is 10.233.1.1, container IP is 10.233.1.2
> error: expression does not evaluate to a derivation (or a set or list of those)
> /run/current-system/sw/bin/nixos-container: failed to build initial container configuration
> ```
>
> I need to investigate that tomorrow if the same thing is working for you.

@schmittlauch Not sure if this is a copy/paste mishap but your path `--nixos-path` should point to the **nixos** directory, not the root nixpkgs: `<nixpkgs>/nixos`
