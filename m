From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/adguardhome: init
Date: Fri, 30 Apr 2021 15:04:51 +0000
Message-ID: <120568.rc623951793@nixpkgs.nixlore.dev>
In-Reply-To: <120568.rc623824159@nixpkgs.nixlore.dev>
References: <120568@nixpkgs.nixlore.dev> <120568.rc623824159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120568#discussion_r623951793
X-GitHub-Login: aanderse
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

I strongly agree with @dotlambda on this.
