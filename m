From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/distccd: init
Date: Sun, 29 Aug 2021 09:20:18 +0000
Message-ID: <135182.rc697984680@nixpkgs.nixlore.dev>
In-Reply-To: <135182.rc693795565@nixpkgs.nixlore.dev>
References: <135182@nixpkgs.nixlore.dev> <135182.rc693795565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135182#discussion_r697984680
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/distccd.nix b/nixos/modules/services/development/distccd.nix
> @@ -0,0 +1,144 @@
> [...]
> +        description = ''
> +          Opens the specified TCP port for distcc.
> +        '';
> +      };
> +
> +      package = mkOption {
> +        type = types.package;
> +        default = pkgs.distcc;

Done
