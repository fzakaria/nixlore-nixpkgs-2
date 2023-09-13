From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] package the maintainer vim and lua updaters
Date: Wed, 13 Sep 2023 08:56:14 +0000
Message-ID: <253714.rc1324200154@nixpkgs.nixlore.dev>
In-Reply-To: <253714.rc1320901167@nixpkgs.nixlore.dev>
References: <253714@nixpkgs.nixlore.dev> <253714.rc1320901167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253714#discussion_r1324200154
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/updater.nix b/pkgs/applications/editors/vim/plugins/updater.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  pythonPath = [
> +    python3Packages.gitpython
> +  ];
> +
> +  dontUnpack = true;
> +
> +  env = lib.optionals updateTreesitter  { NVIM_TREESITTER = "${vimPlugins.nvim-treesitter}/lockfile.json"; };

haha yeah makes sense

> Maybe we don't want this, and we should just wait for the nixpkgs CLI which would possibly make running maintainer scripts easier

not sure what you are referencing to. Any link ?
