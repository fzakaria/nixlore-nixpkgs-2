From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] programs.neovim: init
Date: Wed, 23 Sep 2020 15:47:34 +0000
Message-ID: <98506.rc493700580@nixpkgs.nixlore.dev>
In-Reply-To: <98506.patch.76cecfeda0eb@nixpkgs.nixlore.dev>
References: <98506@nixpkgs.nixlore.dev> <98506.patch.76cecfeda0eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98506#discussion_r493700580
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/neovim.nix b/nixos/modules/programs/neovim.nix
> @@ -0,0 +1,183 @@
> [...]
> +      readOnly = true;
> +      description = "Resulting customized neovim package.";
> +    };
> +
> +    runtime = mkOption {
> +      default = {};
> +      example = literalExample ''
> +        { example-configuration-file =

Maybe give the `ftplugin` example here.
