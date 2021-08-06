From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starship: init module
Date: Fri, 06 Aug 2021 17:23:59 +0000
Message-ID: <132841.rc684392557@nixpkgs.nixlore.dev>
In-Reply-To: <132841.rc684160208@nixpkgs.nixlore.dev>
References: <132841@nixpkgs.nixlore.dev> <132841.rc684160208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132841#discussion_r684392557
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/starship.nix b/nixos/modules/programs/starship.nix
> @@ -0,0 +1,62 @@
> [...]
> +      default = true;
> +      type = types.bool;
> +      description = ''
> +        Whether to enable Zsh integration.
> +      '';
> +    };
> +
> +    enableFishIntegration = mkOption {

Was annoying to write the emacs condition in fish, and i got lazy.
