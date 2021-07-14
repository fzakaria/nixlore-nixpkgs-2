From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: document plugins
Date: Wed, 14 Jul 2021 21:44:53 +0000
Message-ID: <130206.rc669976172@nixpkgs.nixlore.dev>
In-Reply-To: <130206.patch.f620722174e7@nixpkgs.nixlore.dev>
References: <130206@nixpkgs.nixlore.dev> <130206.patch.f620722174e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130206#discussion_r669976172
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/vim.section.md b/doc/languages-frameworks/vim.section.md
> @@ -154,6 +154,43 @@ in
> [...]
> +        configure = {
> +          packages.myPlugins = with pkgs.vimPlugins; {
> +            start = [
> +              (
> +                nvim-treesitter.withPlugins (
> +                  p: [
> +                    p.tree-sitter-nix
> +                    p.tree-sitter-python

```suggestion
                  plugins: with plugins; [
                    tree-sitter-nix
                    tree-sitter-python
```

Far more pleasant to read that way.
