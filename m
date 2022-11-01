From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.nvim-treesitter: add tree sitter grammars
Date: Tue, 01 Nov 2022 22:29:50 +0000
Message-ID: <198606.rc1010961030@nixpkgs.nixlore.dev>
In-Reply-To: <198606.rc1010920613@nixpkgs.nixlore.dev>
References: <198606@nixpkgs.nixlore.dev> <198606.rc1010920613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198606#discussion_r1010961030
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
> @@ -0,0 +1,1374 @@
> [...]
> +    source = fetchFromGitHub {
> +      owner = "tree-sitter";
> +      repo = "tree-sitter-typescript";
> +      rev = "0ab9d99867435a7667c5548a6617a6bf73dbd830";
> +      hash = "sha256-Nx+K7Ic/ePKAXPIMlrRn6zELYE59f/FnnZ/LM5ELaU8=";
> +    };
> +    location = "typescript";
> +

I will fix this in a new pr
