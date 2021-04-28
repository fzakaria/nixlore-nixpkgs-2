From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/adguardhome: init
Date: Wed, 28 Apr 2021 01:01:37 +0000
Message-ID: <120568.rc621731411@nixpkgs.nixlore.dev>
In-Reply-To: <120568.patch.a2e0d1c81b03@nixpkgs.nixlore.dev>
References: <120568@nixpkgs.nixlore.dev> <120568.patch.a2e0d1c81b03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120568#discussion_r621731411
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/adguardhome.nix b/nixos/modules/services/networking/adguardhome.nix
> @@ -0,0 +1,97 @@
> [...]
> +      default = "syslog";
> +      type = nullOr (either path (enum [ "syslog" ]));
> +      description = ''
> +        Path to log file. If null: write to stdout; if 'syslog': write to system log.
> +      '';
> +    };
> +
> +    pidFile = mkOption {

Under what scenario does this need to be configurable?
