From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: document plugins
Date: Thu, 15 Jul 2021 18:55:30 +0000
Message-ID: <130206.rc670728041@nixpkgs.nixlore.dev>
In-Reply-To: <130206.rc670725386@nixpkgs.nixlore.dev>
References: <130206@nixpkgs.nixlore.dev> <130206.rc670725386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130206#discussion_r670728041
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/vim.section.md b/doc/languages-frameworks/vim.section.md
> @@ -154,6 +154,43 @@ in
> [...]
> +the required tree-sitter grammars at run time with `:TSInstall`. This works
> +poorly on NixOS.  Instead, to install the `nvim-treesitter` plugins with a set
> +of precompiled grammars, you can use `nvim-treesitter.withPlugins` function:
> +
> +```nix
> +{ pkgs, ... }:
> +{
> +  environment.systemPackages = [

well it's mimicked on the previous example, so that it looks like all those example use the same mechanisms instead of looking radically different.
