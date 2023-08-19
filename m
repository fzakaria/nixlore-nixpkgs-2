From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vimPlugins.efmls-configs-nvim: init at 2023-08-19
Date: Sat, 19 Aug 2023 18:43:43 +0000
Message-ID: <250233.rc1299239662@nixpkgs.nixlore.dev>
In-Reply-To: <250233@nixpkgs.nixlore.dev>
References: <250233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250233#discussion_r1299239662
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/aliases.nix b/pkgs/applications/editors/vim/plugins/aliases.nix
> @@ -95,6 +95,7 @@ mapAliases (with prev; {
>    neosnippet          = neosnippet-vim;
>    The_NERD_Commenter  = nerdcommenter;
>    The_NERD_tree       = nerdtree;
> +  nvchad-extensions   = throw "nvchad-extensions: plugin has been deleted by upstream"; # Added 2023-08-19

this will get overwritten by the deprecation, so should be safe to remove, `vimPlugins: resolve github repository redirects` can be squashed (rebased) into this commit as well since it is just sorting
