From: "colin-heffernan" <colin-heffernan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] neovimUtils: put optional plugins in incorrect folder
Date: Sun, 18 Sep 2022 20:26:34 +0000
Message-ID: <191733.rc973771243@nixpkgs.nixlore.dev>
In-Reply-To: <191733.rc973765555@nixpkgs.nixlore.dev>
References: <191733@nixpkgs.nixlore.dev> <191733.rc973765555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191733#discussion_r973771243
X-GitHub-Login: colin-heffernan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/tests/default.nix b/pkgs/applications/editors/neovim/tests/default.nix
> @@ -222,4 +222,27 @@ rec {
>      export HOME=$TMPDIR
>      ${nvimWithLuaPackages}/bin/nvim -i NONE --noplugin -es
>    '';
> +
> +  # nixpkgs should install optional packages in the opt folder
> +  nvim_with_opt_plug = neovim.override {

Everything is renamed.
