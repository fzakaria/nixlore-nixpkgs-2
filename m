From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vimPlugins: treesitter-endwise, auto-hlsearch, update
Date: Tue, 28 Mar 2023 15:05:44 +0000
Message-ID: <223493.rc1150769388@nixpkgs.nixlore.dev>
In-Reply-To: <223493.patch.0e6f72b13567@nixpkgs.nixlore.dev>
References: <223493@nixpkgs.nixlore.dev> <223493.patch.0e6f72b13567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223493#discussion_r1150769388
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
> @@ -1196,3 +1197,4 @@ https://github.com/ziglang/zig.vim/,,
>  https://github.com/mickael-menu/zk-nvim/,HEAD,
>  https://github.com/troydm/zoomwintab.vim/,,
>  https://github.com/nanotee/zoxide.vim/,,
> +https://github.com/asiryk/auto-hlsearch.nvim/,,

please keep this list sorted, the update script should do this automatically if you do this
```bash
pkgs/applications/editors/vim/plugins/update.py --add asiryk/auto-hlsearch.nvim --add RRethy/nvim-treesitter-endwise
```
then you can remove the update commits if you want
