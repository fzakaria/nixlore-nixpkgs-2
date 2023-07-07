From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/direnv: init
Date: Fri, 07 Jul 2023 13:24:04 +0000
Message-ID: <241528.rc1255819365@nixpkgs.nixlore.dev>
In-Reply-To: <241528.patch.194a3a7d97d3@nixpkgs.nixlore.dev>
References: <241528@nixpkgs.nixlore.dev> <241528.patch.194a3a7d97d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241528#discussion_r1255819365
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/direnv.nix b/nixos/modules/programs/direnv.nix
> @@ -0,0 +1,136 @@
> [...]
> +  ...
> +}: let
> +  cfg = config.programs.direnv;
> +in {
> +
> +  options.programs.direnv = {
> +
> +    enable = lib.mkOption {

There is a util function `mkEnableOption` for bool option.

Example: https://github.com/NixOS/nixpkgs/blob/873012e0ac6c4feb66eeb88d7e14df4a8323f565/nixos/modules/services/hardware/kanata.nix#L142
