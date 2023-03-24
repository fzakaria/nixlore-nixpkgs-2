From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/i2pd: add options, harden service
Date: Fri, 24 Mar 2023 17:04:39 +0000
Message-ID: <216642.rc1147853055@nixpkgs.nixlore.dev>
In-Reply-To: <216642.patch.d54587e0301d@nixpkgs.nixlore.dev>
References: <216642@nixpkgs.nixlore.dev> <216642.patch.d54587e0301d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216642#discussion_r1147853055
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/i2pd.nix b/nixos/modules/services/networking/i2pd.nix
> @@ -79,7 +105,7 @@ let
>        # This option is defined here because exploratory tunnels (in main config) do not support it
>        lengthVariance = mkOption {
>          type = types.int;
> -        description = lib.mdDoc "Random number of hops to add or subtract to an ${name} tunnel between -3 and 3";
> +        description = lib.mdDoc "Random number of hops to add or subtract to an ${name} tunnel.";

Don't remove clarifications from descriptions (unless of course they're invalid), also descriptions shouldn't end with . (since your updating the module you can clean up any descriptions ending with .
