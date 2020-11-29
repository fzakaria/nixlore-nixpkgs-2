From: "jupblb" <jupblb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: update
Date: Sun, 29 Nov 2020 21:15:45 +0000
Message-ID: <104947.rc532267413@nixpkgs.nixlore.dev>
In-Reply-To: <104947.rc530708607@nixpkgs.nixlore.dev>
References: <104947@nixpkgs.nixlore.dev> <104947.rc530708607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104947#discussion_r532267413
X-GitHub-Login: jupblb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/generated.nix b/pkgs/misc/vim-plugins/generated.nix
> @@ -6699,18 +6699,6 @@ let
>      meta.homepage = "https://github.com/tpope/vim-sleuth/";
>    };
>  
> -  vim-slime = buildVimPluginFrom2Nix {

For some reason running `update.py` returns `HTTP Error 404` for `vim-slime` alone. The author must have removed the plugin from `vim-plugin-names` and later added it back and amended the commit (but the plugin got removed from `generated.nix` and it may have been a bit unintuitive behavior).
