From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/direnv: init
Date: Wed, 05 Jul 2023 05:33:53 +0000
Message-ID: <241528.rc1252558371@nixpkgs.nixlore.dev>
In-Reply-To: <241528.patch.194a3a7d97d3@nixpkgs.nixlore.dev>
References: <241528@nixpkgs.nixlore.dev> <241528.patch.194a3a7d97d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241528#discussion_r1252558371
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/direnv.nix b/nixos/modules/programs/direnv.nix
> @@ -0,0 +1,88 @@
> [...]
> +    programs = {
> +      zsh.interactiveShellInit = ''
> +        eval "$(direnv hook zsh)"
> +      '';
> +      bash.interactiveShellInit = ''
> +        eval "$(direnv hook bash)"
> +      '';
> +      fish.interactiveShellInit = ''

What if there is already such an attribute with a custom value? Is this going to override it ?
