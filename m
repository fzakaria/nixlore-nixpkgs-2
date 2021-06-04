From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handlr: install shell completions for zsh and fish
Date: Fri, 04 Jun 2021 08:20:45 +0000
Message-ID: <125594.rc645385030@nixpkgs.nixlore.dev>
In-Reply-To: <125594.patch.17e90ebdb802@nixpkgs.nixlore.dev>
References: <125594@nixpkgs.nixlore.dev> <125594.patch.17e90ebdb802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125594#discussion_r645385030
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/handlr/default.nix b/pkgs/tools/misc/handlr/default.nix
> @@ -13,13 +13,19 @@ rustPlatform.buildRustPackage rec {
> [...]
>  
>    preCheck = ''
>      export HOME=$TEMPDIR
>    '';
>  
> +  postInstall = ''
> +    installShellCompletion \
> +      --zsh  completions/_handlr \

No bash?
