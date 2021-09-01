From: "gpanders" <gpanders@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim: allow extra Lua packages
Date: Wed, 01 Sep 2021 01:42:27 +0000
Message-ID: <136315.rc699782412@nixpkgs.nixlore.dev>
In-Reply-To: <136315.rc699730867@nixpkgs.nixlore.dev>
References: <136315@nixpkgs.nixlore.dev> <136315.rc699730867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136315#discussion_r699782412
X-GitHub-Login: gpanders
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/tests.nix b/pkgs/applications/editors/neovim/tests.nix
> @@ -132,4 +139,6 @@ rec {
>      extraName = "-pathogen";
>      configure.pathogen.pluginNames = [ "vim-nix" ];
>    };
> +
> +  test_nvim_with_lua_packages = wrapNeovim2 "-with-lua-packages" nvimWithLuaPackages;

Done
