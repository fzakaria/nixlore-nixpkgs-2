From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins.himalaya-vim: fix failing build
Date: Tue, 03 Aug 2021 09:55:33 +0000
Message-ID: <132517.rc681613519@nixpkgs.nixlore.dev>
In-Reply-To: <132517.patch.450721440a4f@nixpkgs.nixlore.dev>
References: <132517@nixpkgs.nixlore.dev> <132517.patch.450721440a4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132517#discussion_r681613519
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
> @@ -66,7 +66,7 @@
>  , openssl
>  , pkg-config
>  
> -# vim-go dependencies
> +  # vim-go dependencies

```suggestion
# vim-go dependencies
```
