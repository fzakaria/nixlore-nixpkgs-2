From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Adding vim plugins
Date: Fri, 19 Feb 2021 13:40:04 +0000
Message-ID: <113640.rc579192047@nixpkgs.nixlore.dev>
In-Reply-To: <113640.patch.8594e2969565@nixpkgs.nixlore.dev>
References: <113640@nixpkgs.nixlore.dev> <113640.patch.8594e2969565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113640#discussion_r579192047
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/generated.nix b/pkgs/misc/vim-plugins/generated.nix
> @@ -3827,6 +3827,18 @@ let
>      meta.homepage = "https://github.com/sainnhe/sonokai/";
>    };
>  
> +  sonokai = buildVimPluginFrom2Nix {
> +    pname = "sonokai";

This is still duplicated.
