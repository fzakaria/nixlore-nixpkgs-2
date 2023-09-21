From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-navic: add nvim-lspconfig dependency
Date: Thu, 21 Sep 2023 17:26:50 +0000
Message-ID: <256277.rc1333392468@nixpkgs.nixlore.dev>
In-Reply-To: <256277@nixpkgs.nixlore.dev>
References: <256277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256277#discussion_r1333392468
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
> @@ -1167,7 +1167,7 @@ https://github.com/junegunn/vim-plug/,,
>  https://github.com/powerman/vim-plugin-AnsiEsc/,,
>  https://github.com/hasundue/vim-pluto/,HEAD,
>  https://github.com/sheerun/vim-polyglot/,,
> -https://github.com/jakwings/vim-pony/,,
> +https://github.com/jmcomets/vim-pony/,,

That looks like a different plugin

https://web.archive.org/web/20220914015233/https://github.com/jakwings/vim-pony

Seems like 9bf526ee410377838431d5541e7c50572054dbc4 doesn't need the update to work, so maybe the updates can just be removed?
