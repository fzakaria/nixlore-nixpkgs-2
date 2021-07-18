From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: document plugins
Date: Sun, 18 Jul 2021 12:42:27 +0000
Message-ID: <130206.rc671837122@nixpkgs.nixlore.dev>
In-Reply-To: <130206.rc671738655@nixpkgs.nixlore.dev>
References: <130206@nixpkgs.nixlore.dev> <130206.rc671738655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130206#discussion_r671837122
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/vim.section.md b/doc/languages-frameworks/vim.section.md
> @@ -154,6 +154,37 @@ in
> [...]
> +of precompiled grammars, you can use `nvim-treesitter.withPlugins` function:
> +
> +```nix
> +{ pkgs, ... }: {
> +  environment.systemPackages = [
> +    (pkgs.neovim.override {
> +      configure = {
> +        packages.myPlugins = with pkgs.vimPlugins; {

Given that tree-sitter is to be considered experimental until neovim 0.6, let's not recommend it. `vim-nix` is fine.
