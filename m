From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/distccd: init
Date: Sun, 29 Aug 2021 09:06:53 +0000
Message-ID: <135182.rc697983044@nixpkgs.nixlore.dev>
In-Reply-To: <135182.rc693795125@nixpkgs.nixlore.dev>
References: <135182@nixpkgs.nixlore.dev> <135182.rc693795125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135182#discussion_r697983044
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/distccd.nix b/nixos/modules/services/development/distccd.nix
> @@ -0,0 +1,144 @@
> [...]
> +        '';
> +      };
> +
> +      jobTimeout = mkOption {
> +        type = types.nullOr types.int;
> +        default = null;
> +        description = ''
> +          Maximum duration, in seconds, of a single compilation request.

Null means whatever the default is, which is infinite AFAIK
