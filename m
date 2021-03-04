From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugin.nvim-treesitter: Add tree-sitter parsers
Date: Thu, 04 Mar 2021 17:33:25 +0000
Message-ID: <115071.rc587675808@nixpkgs.nixlore.dev>
In-Reply-To: <115071.patch.5c58d59493a7@nixpkgs.nixlore.dev>
References: <115071@nixpkgs.nixlore.dev> <115071.patch.5c58d59493a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115071#discussion_r587675808
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
> @@ -334,6 +337,13 @@ self: super: {
>      dependencies = with super; [ popfix ];
>    });
>  
> +  nvim-treesitter = super.nvim-treesitter.overrideAttrs (old: {
> +    postPatch = ''
> +      rm -rf parser

```suggestion
      rm -r parser
```
