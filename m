From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.nvim-treesitter: add tree sitter grammars
Date: Tue, 01 Nov 2022 21:21:27 +0000
Message-ID: <198606.rc1010913743@nixpkgs.nixlore.dev>
In-Reply-To: <198606.patch.0426b36f9fcf@nixpkgs.nixlore.dev>
References: <198606@nixpkgs.nixlore.dev> <198606.patch.0426b36f9fcf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198606#discussion_r1010913743
X-GitHub-Login: SuperSandro2000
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

I just updated and this syntax did not break. Is this expected? Am I mixing tree-sitter files with https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/tools/parsing/tree-sitter/grammar.nix#L21 ?
