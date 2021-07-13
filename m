From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coqPackages.hierarchy-builder: 1.0.0 -> 1.1.0
Date: Tue, 13 Jul 2021 08:37:43 +0000
Message-ID: <130023.rc668550623@nixpkgs.nixlore.dev>
In-Reply-To: <130023.patch.7ded69f4c413@nixpkgs.nixlore.dev>
References: <130023@nixpkgs.nixlore.dev> <130023.patch.7ded69f4c413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130023#discussion_r668550623
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/hierarchy-builder/default.nix b/pkgs/development/coq-modules/hierarchy-builder/default.nix
> @@ -5,22 +5,25 @@ with lib; mkCoqDerivation {
> [...]
>    inherit version;
>    defaultVersion = with versions; switch coq.coq-version [
> -    { case = isGe "8.12";         out = "1.0.0"; }
> +    { case = isGe "8.12";         out = "1.1.0"; }
>      { case = range "8.11" "8.12"; out = "0.10.0"; }
>    ] null;
> -  release."1.0.0".sha256  = "0yykygs0z6fby6vkiaiv3azy1i9yx4rqg8xdlgkwnf2284hffzpp";
> +  release."1.1.0".sha256  = "sha256-spno5ty4kU4WWiOfzoqbXF8lWlNSlySWcRReR3zE/4Q=";

I'd rather keep both releases...
