From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vimPlugins: add magma-nvim-goose, netman.nvim, mark-radar.nvim, intellitab.nvim
Date: Sun, 19 Mar 2023 19:09:17 +0000
Message-ID: <221633.rc1141451040@nixpkgs.nixlore.dev>
In-Reply-To: <221633.patch.fd694a1b14b4@nixpkgs.nixlore.dev>
References: <221633@nixpkgs.nixlore.dev> <221633.patch.fd694a1b14b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221633#discussion_r1141451040
X-GitHub-Login: figsoda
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

this commit should ideally be distributed into the previous commits - the update script has an `--add` flag to automatically add plugins
