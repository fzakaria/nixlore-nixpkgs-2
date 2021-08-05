From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Partial revert "Convert phases that contain ":" to dont* = true"
Date: Thu, 05 Aug 2021 06:56:46 +0000
Message-ID: <132734.rc683179631@nixpkgs.nixlore.dev>
In-Reply-To: <132734.patch.9ec1f8f88f78@nixpkgs.nixlore.dev>
References: <132734@nixpkgs.nixlore.dev> <132734.patch.9ec1f8f88f78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132734#discussion_r683179631
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/build-vim-plugin.nix b/pkgs/misc/vim-plugins/build-vim-plugin.nix
> @@ -54,7 +54,8 @@ rec {
>      }));
>  
>    buildVimPluginFrom2Nix = attrs: buildVimPlugin ({
> -    dontBuild = true;
> -    dontConfigure = true;
> +    # our vim plugins may override this

```suggestion
    # vim plugins may override this
```
