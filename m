From: "wigust" <wigust@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update gitAndTools.gita and add bash completion
Date: Tue, 02 Jun 2020 20:39:27 +0000
Message-ID: <89085.rc434162030@nixpkgs.nixlore.dev>
In-Reply-To: <89085.rc432988902@nixpkgs.nixlore.dev>
References: <89085@nixpkgs.nixlore.dev> <89085.rc432988902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89085#discussion_r434162030
X-GitHub-Login: wigust
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/gita/default.nix b/pkgs/applications/version-management/git-and-tools/gita/default.nix
> @@ -1,24 +1,38 @@
> [...]
>      setuptools
>    ];
>  
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  postInstall = ''
> +    installShellCompletion --bash --name gita ${
> +      fetchurl {

Done.  Also I enabled tests if you don't mind.
