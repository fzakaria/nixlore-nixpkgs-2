From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] programs.neovim: init
Date: Thu, 24 Sep 2020 23:47:11 +0000
Message-ID: <98506.rc494670113@nixpkgs.nixlore.dev>
In-Reply-To: <98506.rc493700580@nixpkgs.nixlore.dev>
References: <98506@nixpkgs.nixlore.dev> <98506.rc493700580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98506#discussion_r494670113
X-GitHub-Login: teto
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

done
