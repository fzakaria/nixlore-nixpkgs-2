From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim: allow extra Lua packages
Date: Tue, 31 Aug 2021 23:07:59 +0000
Message-ID: <136315.rc699730867@nixpkgs.nixlore.dev>
In-Reply-To: <136315.patch.d37ed0e5ada2@nixpkgs.nixlore.dev>
References: <136315@nixpkgs.nixlore.dev> <136315.patch.d37ed0e5ada2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136315#discussion_r699730867
X-GitHub-Login: teto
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

the test should start neovim to check if the require works.
