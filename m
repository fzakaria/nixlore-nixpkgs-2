From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-generate-config: add 'lib' arg to configuration.nix
Date: Sun, 23 Jul 2023 18:04:04 +0000
Message-ID: <244653.rc1271528179@nixpkgs.nixlore.dev>
In-Reply-To: <244653.rc1271505428@nixpkgs.nixlore.dev>
References: <244653@nixpkgs.nixlore.dev> <244653.rc1271505428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244653#discussion_r1271528179
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
> @@ -126,7 +126,7 @@ in
>        # your system.  Help is available in the configuration.nix(5) man page
>        # and in the NixOS manual (accessible by running `nixos-help`).
>  
> -      { config, pkgs, ... }:
> +      { config, lib, pkgs, ... }:

`options` is basically only useful to module authors and probably distracting for beginners, and I think `utils` is [frowned upon](https://github.com/NixOS/nixpkgs/pull/160489#issuecomment-1049692147)
