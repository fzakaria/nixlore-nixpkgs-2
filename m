From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Add package warnings
Date: Thu, 27 Jul 2023 17:36:52 +0000
Message-ID: <177272.rc1276613085@nixpkgs.nixlore.dev>
In-Reply-To: <177272.rc1275407166@nixpkgs.nixlore.dev>
References: <177272@nixpkgs.nixlore.dev> <177272.rc1275407166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177272#discussion_r1276613085
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
> @@ -25,11 +25,18 @@ let
> [...]
> +    # see also https://github.com/NixOS/nixpkgs/pull/207187
>      warnings = mkOption {
>        type = types.listOf types.str;
>        default = [];
>        internal = true;
>      };
> +    assertions = mkOption {
> +      type = types.listOf types.unspecified;

This is simply copied out of the NixOS module and is only temporary, the full type should be specified in https://github.com/NixOS/nixpkgs/pull/207187#issuecomment-1631102876
