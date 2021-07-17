From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: document plugins
Date: Sat, 17 Jul 2021 11:17:35 +0000
Message-ID: <130206.rc671678338@nixpkgs.nixlore.dev>
In-Reply-To: <130206.rc671671983@nixpkgs.nixlore.dev>
References: <130206@nixpkgs.nixlore.dev> <130206.rc671671983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130206#discussion_r671678338
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/vim.section.md b/doc/languages-frameworks/vim.section.md
> @@ -154,6 +154,37 @@ in
> [...]
> +        };
> +      };
> +    })
> +  ];
> +}
> +```
> +
> +To enable all grammars packaged in nixpkgs, use `pkgs.vimPlugins.nvim-treesitter.withPlugins (plugins: pkgs.tree-sitter.allGrammars)`.

fixed
