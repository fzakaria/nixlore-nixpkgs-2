From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postman: 9.1.4 -> 9.2.0
Date: Wed, 01 Dec 2021 11:28:10 +0000
Message-ID: <147845.rc760095761@nixpkgs.nixlore.dev>
In-Reply-To: <147845.rc759082541@nixpkgs.nixlore.dev>
References: <147845@nixpkgs.nixlore.dev> <147845.rc759082541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147845#discussion_r760095761
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/postman/default.nix b/pkgs/development/web/postman/default.nix
> @@ -96,10 +127,11 @@ stdenv.mkDerivation rec {
> [...]
>  
> +
>    meta = with lib; {
> -    homepage = "https://www.getpostman.com";
> +    homepage = "https://www.postman.com/";
>      description = "API Development Environment";
> -    license = licenses.postman;
> +    #license = licenses.postman;

That's a pretty decent solution considering the alternatives. To be clear, `allowUnfree` is always present in your `flake.nix`, right? That is, I'm guessing that "I usually" means "When I clone a new instance of `nixpkgs`".
