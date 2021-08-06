From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starship: init module
Date: Fri, 06 Aug 2021 17:24:30 +0000
Message-ID: <132841.rc684392842@nixpkgs.nixlore.dev>
In-Reply-To: <132841.rc684160208@nixpkgs.nixlore.dev>
References: <132841@nixpkgs.nixlore.dev> <132841.rc684160208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132841#discussion_r684392842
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

I just don't know fish well, and didnt really want to take the time to learn it. You are welcome to write something equivalent and I will add it back.
