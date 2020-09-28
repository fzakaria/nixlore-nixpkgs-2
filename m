From: "sumnerevans" <sumnerevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] programs.neovim: init
Date: Mon, 28 Sep 2020 17:42:07 +0000
Message-ID: <98506.rc496124861@nixpkgs.nixlore.dev>
In-Reply-To: <98506.rc496103510@nixpkgs.nixlore.dev>
References: <98506@nixpkgs.nixlore.dev> <98506.rc496103510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98506#discussion_r496124861
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/neovim.nix b/nixos/modules/programs/neovim.nix
> @@ -0,0 +1,165 @@
> [...]
> +              # manually loadable by calling `:packadd $plugin-name`
> +              opt = [ ];
> +            };
> +          };
> +      '';
> +      description = ''
> +        Generate your init file from your list of plugins and custom commands.
> +        Neovim will then be wrapped to load <command>nvim -u /nix/store/<hash>-vimrc</command>

Is there a fork for the revert/fix of this?
