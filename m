From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vimplugins: update.py supports GitHub Access tokens; add completion-nvim, completion-treesitter
Date: Sun, 05 Jul 2020 10:42:00 +0000
Message-ID: <91656.rc449862289@nixpkgs.nixlore.dev>
In-Reply-To: <91656.patch.794a34bcb298@nixpkgs.nixlore.dev>
References: <91656@nixpkgs.nixlore.dev> <91656.patch.794a34bcb298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91656#discussion_r449862289
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/generated.nix b/pkgs/misc/vim-plugins/generated.nix
> @@ -844,6 +844,18 @@ let
>      meta.homepage = "https://github.com/rhysd/committia.vim/";
>    };
>  
> +  completion-nvim = buildVimPluginFrom2Nix {
> +    pname = "completion-nvim";
> +    version = "2020-07-05";
> +    src = fetchFromGitHub {
> +      owner = "haorenW1025";

a few plugins recently moved under the org "nvim-lua" so htis is the new home
