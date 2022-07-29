From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: present how to create a vim-plugin overlay
Date: Fri, 29 Jul 2022 09:14:48 +0000
Message-ID: <126633.rc933038193@nixpkgs.nixlore.dev>
In-Reply-To: <126633.patch.800323c0c069@nixpkgs.nixlore.dev>
References: <126633@nixpkgs.nixlore.dev> <126633.patch.800323c0c069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126633#discussion_r933038193
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/vim.section.md b/doc/languages-frameworks/vim.section.md
> @@ -182,6 +182,23 @@ of precompiled grammars, you can use `nvim-treesitter.withPlugins` function:
> [...]
>  To enable all grammars packaged in nixpkgs, use `(pkgs.vimPlugins.nvim-treesitter.withPlugins (plugins: pkgs.tree-sitter.allGrammars))`.
>  
> +You can use the updater script to generate basic packages out of a custom vim
> +plugin list:
> +```
> +pkgs/applications/editors/vim/plugins/update.py -i vim-plugin-names -o generated.nix --no-commit
> +```
> +with the content of "vim-plugin-names" be like:

```suggestion
with the contents of `vim-plugin-names` being for example:
```

Also please use empty lines between paragraphs for better source readability.
