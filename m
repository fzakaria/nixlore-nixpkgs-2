From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.vim-markdown-composer: init at 2020-08-15
Date: Wed, 04 Nov 2020 21:26:41 +0000
Message-ID: <102824.rc517640676@nixpkgs.nixlore.dev>
In-Reply-To: <102824.patch.0c7318a22de0@nixpkgs.nixlore.dev>
References: <102824@nixpkgs.nixlore.dev> <102824.patch.0c7318a22de0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102824#discussion_r517640676
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
> @@ -468,6 +468,36 @@ self: super: {
>      '';
>    });
>  
> +  vim-markdown-composer = let
> +    rev = "c0f98ec3d6c4cb49455c18f2aeb83c0dcbad1bc4";
> +    version = "git-${rev}";

please refer to original package, instead of declaring the src twice
