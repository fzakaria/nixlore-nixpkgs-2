From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/adguardhome: init
Date: Fri, 30 Apr 2021 12:02:51 +0000
Message-ID: <120568.rc623824159@nixpkgs.nixlore.dev>
In-Reply-To: <120568.patch.a2e0d1c81b03@nixpkgs.nixlore.dev>
References: <120568@nixpkgs.nixlore.dev> <120568.patch.a2e0d1c81b03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120568#discussion_r623824159
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/adguardhome.nix b/nixos/modules/services/networking/adguardhome.nix
> @@ -0,0 +1,88 @@
> [...]
> +    stateDir = mkOption {
> +      default = "AdGuardHome";
> +      type = str;
> +      description = ''
> +        Directory below <literal>/var/lib</literal> to store AdGuard Home's data
> +        and configuration."
> +      '';
> +    };

If it's below `/var/lib` anyway, there's no use in making this configurable, is there?
