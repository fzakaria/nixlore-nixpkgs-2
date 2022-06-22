From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins: update
Date: Wed, 22 Jun 2022 07:26:16 +0000
Message-ID: <178520.rc903378793@nixpkgs.nixlore.dev>
In-Reply-To: <178520.patch.d354014efa53@nixpkgs.nixlore.dev>
References: <178520@nixpkgs.nixlore.dev> <178520.patch.d354014efa53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178520#discussion_r903378793
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/update.py b/pkgs/applications/editors/vim/plugins/update.py
> @@ -116,13 +116,7 @@ def plugin2nix(self, pdesc: PluginDesc, plugin: pluginupdate.Plugin) -> str:
> [...]
> -
> -    # whitelist
> -    luaPlugins = run_nix_expr(GET_PLUGINS_LUA) + [
> -        "diffview-nvim",
> -        "marks-nvim",
> -        "nvim-biscuits"
> -    ]
> +    luaPlugins = run_nix_expr(GET_PLUGINS_LUA)

I dont understand how it is still there, most likely I forgot to commit those removal back (they dont exist in my fork). Well spotted.
