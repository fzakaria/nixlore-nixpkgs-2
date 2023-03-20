From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vimPlugins: add magma-nvim-goose, netman.nvim, mark-radar.nvim, intellitab.nvim
Date: Mon, 20 Mar 2023 08:03:50 +0000
Message-ID: <221633.rc1141746707@nixpkgs.nixlore.dev>
In-Reply-To: <221633.rc1141451040@nixpkgs.nixlore.dev>
References: <221633@nixpkgs.nixlore.dev> <221633.rc1141451040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221633#discussion_r1141746707
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
> @@ -332,7 +332,7 @@ https://github.com/Darazaki/indent-o-matic/,,
>  https://github.com/Yggdroot/indentLine/,,
>  https://github.com/ciaranm/inkpot/,,
>  https://github.com/jbyuki/instant.nvim/,HEAD,
> -https://github.com/pta2002/intellitab.nvim,,
> +https://github.com/pta2002/intellitab.nvim/,,

Ok I understand now.
I just rebased of master and fixed the `sg-nvim` issue.
The commits should now be properly organized.
Please note, that I had to manually "downgrade" the version of `nvim-tree-lua` by one commit because it was not building properly (duplicated tag error).
