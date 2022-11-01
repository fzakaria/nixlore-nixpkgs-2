From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.nvim-treesitter: add tree sitter grammars
Date: Tue, 01 Nov 2022 21:28:12 +0000
Message-ID: <198606.rc1010918901@nixpkgs.nixlore.dev>
In-Reply-To: <198606.patch.ca846a348f8a@nixpkgs.nixlore.dev>
References: <198606@nixpkgs.nixlore.dev> <198606.patch.ca846a348f8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198606#discussion_r1010918901
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
> @@ -0,0 +1,1374 @@
> [...]
> +    source = fetchFromGitHub {
> +      owner = "ckafi";
> +      repo = "tree-sitter-elvish";
> +      rev = "f32711e31e987fd5c2c002f3daba02f25c68672f";
> +      hash = "sha256-/3npcIfTH8w5ekLTb//ZCTxuSGhOXkUBaCq3WWcK2J4=";
> +    };
> +  };
> +  embedded_template = buildGrammar {

This should get an alias from embedded-template
