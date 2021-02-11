From: "vdemeester" <vdemeester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tektoncd-cli: cleanup
Date: Thu, 11 Feb 2021 14:43:12 +0000
Message-ID: <112755.rc574555655@nixpkgs.nixlore.dev>
In-Reply-To: <112755.rc574424417@nixpkgs.nixlore.dev>
References: <112755@nixpkgs.nixlore.dev> <112755.rc574424417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112755#discussion_r574555655
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/tektoncd-cli/default.nix b/pkgs/applications/networking/cluster/tektoncd-cli/default.nix
> @@ -13,35 +13,39 @@ buildGoModule rec {
> [...]
> +  ];
>  
>    nativeBuildInputs = [ installShellFiles ];
>  
> -  buildPhase = ''
> -    make bin/tkn
> +  checkPhase = ''
> +    make test-unit

I think it looks good 😉
