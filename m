From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] vimPlugins.lingua-franca: init at 2021-9-5
Date: Sun, 31 Oct 2021 21:59:15 +0000
Message-ID: <144040.rc739881929@nixpkgs.nixlore.dev>
In-Reply-To: <144040.patch.f9ee79e6cdad@nixpkgs.nixlore.dev>
References: <144040@nixpkgs.nixlore.dev> <144040.patch.f9ee79e6cdad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144040#discussion_r739881929
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/generated.nix b/pkgs/misc/vim-plugins/generated.nix
> @@ -2517,6 +2517,18 @@ final: prev:
>      meta.homepage = "https://github.com/edwinb/idris2-vim/";
>    };
>  
> +  lingua-franca = buildVimPluginFrom2Nix {

Please also commit the change in ``vim-plugin-names``.
