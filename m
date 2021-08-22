From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/distccd: init
Date: Sun, 22 Aug 2021 06:16:10 +0000
Message-ID: <135182.rc693449008@nixpkgs.nixlore.dev>
In-Reply-To: <135182.rc693448223@nixpkgs.nixlore.dev>
References: <135182@nixpkgs.nixlore.dev> <135182.rc693448223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135182#discussion_r693449008
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/distccd.nix b/nixos/modules/services/development/distccd.nix
> @@ -0,0 +1,138 @@
> [...]
> +        description = ''
> +          Maximum number of tasks distccd shoudl execute at any time.
> +        '';
> +      };
> +
> +
> +      nice = mkOption {
> +        type = types.nullOr types.int;

Can I do that?
