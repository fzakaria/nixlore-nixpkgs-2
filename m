From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.nvim-treesitter: add tree sitter grammars
Date: Tue, 01 Nov 2022 23:21:21 +0000
Message-ID: <198606.rc1010989314@nixpkgs.nixlore.dev>
In-Reply-To: <198606.rc1010913743@nixpkgs.nixlore.dev>
References: <198606@nixpkgs.nixlore.dev> <198606.rc1010913743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198606#discussion_r1010989314
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/vim.section.md b/doc/languages-frameworks/vim.section.md
> @@ -170,8 +170,8 @@ of precompiled grammars, you can use `nvim-treesitter.withPlugins` function:
>        start = [
>          (nvim-treesitter.withPlugins (
>            plugins: with plugins; [
> -            tree-sitter-nix
> -            tree-sitter-python
> +            nix
> +            python

there are definitely ways but im not sure if this is going to be worth it, since there might still be reasons to use the grammars from tree-sitter for example if its not included in nvim-treesitter
