From: "abyxcos" <abyxcos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dhcpcd: add IPv6rs option
Date: Thu, 09 Feb 2023 22:19:49 +0000
Message-ID: <215493.rc1102083408@nixpkgs.nixlore.dev>
In-Reply-To: <215493.patch.3ab26f9f0021@nixpkgs.nixlore.dev>
References: <215493@nixpkgs.nixlore.dev> <215493.patch.3ab26f9f0021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215493#discussion_r1102083408
X-GitHub-Login: abyxcos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dhcpcd.nix b/nixos/modules/services/networking/dhcpcd.nix
> @@ -160,6 +163,16 @@ in
> [...]
>      };
>  
> +    networking.dhcpcd.IPv6rs = mkOption {
> +      type = types.nullOr types.bool;
> +      default = null;
> +      description = lib.mdDoc ''
> +        Force enable of disable solicitation and receipt of IPv6 Router Advertisements.
> +        Is required, for example, when using a static unique local IPv6 address (ULA)

This is required, for example
