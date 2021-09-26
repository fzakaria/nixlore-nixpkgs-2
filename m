From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: present how to create a vim-plugin overlay
Date: Sun, 26 Sep 2021 22:50:13 +0000
Message-ID: <126633.rc716274292@nixpkgs.nixlore.dev>
In-Reply-To: <126633.rc701770159@nixpkgs.nixlore.dev>
References: <126633@nixpkgs.nixlore.dev> <126633.rc701770159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126633#discussion_r716274292
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/vim.section.md b/doc/languages-frameworks/vim.section.md
> @@ -181,6 +181,22 @@ of precompiled grammars, you can use `nvim-treesitter.withPlugins` function:
> [...]
> +with the content of vim-plugin-names be like:
> +```
> +pwntester/octo.nvim
> +```
> +You can reference the generated vim plugins by:
> +```nix
> +myVimPlugins = pkgs.vimPlugins.extend (
> +  (pkgs.callPackage generated.nix {})

fixed
