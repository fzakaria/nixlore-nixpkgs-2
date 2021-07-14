From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: document plugins
Date: Wed, 14 Jul 2021 23:36:33 +0000
Message-ID: <130206.rc670022254@nixpkgs.nixlore.dev>
In-Reply-To: <130206.patch.f620722174e7@nixpkgs.nixlore.dev>
References: <130206@nixpkgs.nixlore.dev> <130206.patch.f620722174e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130206#discussion_r670022254
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/vim.section.md b/doc/languages-frameworks/vim.section.md
> @@ -154,6 +154,43 @@ in
> [...]
> +      }
> +    )
> +  ];
> +}
> +```
> +
> +To enable all grammars packaged in nixpkgs, use `nvim-treesitter.withPlugins (p:
> +pkgs.tree-sitter.allGrammars)`.

```suggestion
To enable all grammars packaged in nixpkgs, use `(nvim-treesitter.withPlugins (p:
pkgs.tree-sitter.allGrammars))`.
```
