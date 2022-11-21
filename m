From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvim-treesitter: declarative install of parsers causes errors
Date: Mon, 21 Nov 2022 13:50:40 +0000
Message-ID: <189838.c1322095963@nixpkgs.nixlore.dev>
In-Reply-To: <189838@nixpkgs.nixlore.dev>
References: <189838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189838#issuecomment-1322095963
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Removing the Lua workarounds and changing from `nvim-treesitter` to `nvim-treesitter.withAllGrammars` as of `52b2ac8` causes this on launch for me:
> 
> ```
> Error detected while processing /home/sam/.config/nvim/plugin/treesitter.lua:
> Parser dir ' /nix/store/52lh6vpwsbmghgz6z1hgmh408n675jzh-vim-pack-dir/pack/myNeovimPackages/start/nvim
> -treesitter/parser ' should be read/write (see README on how to configure an alternative install locat
> ion) /nix/store/52lh6vpwsbmghgz6z1hgmh408n675jzh-vim-pack-dir/pack/myNeovimPackages/start/nvim-treesit
> ter/parser '
> ```

Does not happen in `690ffff026b4e635b46f69002c0f4e81c65dfc2e`
