From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] programs.neovim: init
Date: Fri, 25 Sep 2020 08:35:09 +0000
Message-ID: <98506.rc494834666@nixpkgs.nixlore.dev>
In-Reply-To: <98506.patch.76cecfeda0eb@nixpkgs.nixlore.dev>
References: <98506@nixpkgs.nixlore.dev> <98506.patch.76cecfeda0eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98506#discussion_r494834666
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/neovim.nix b/nixos/modules/programs/neovim.nix
> @@ -0,0 +1,167 @@
> [...]
> +              # manually loadable by calling `:packadd $plugin-name`
> +              opt = [ ];
> +            };
> +          };
> +      '';
> +      description = ''
> +        Generate your init file from your list of plugins and custom commands,
> +        Neovim will then be wrapped to load <command>nvim -u /nix/store/hash-vimrc</command>

```suggestion
        Neovim will then be wrapped to load <command>nvim -u /nix/store/<hash>-vimrc</command>.
```
