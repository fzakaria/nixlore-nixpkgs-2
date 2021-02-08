From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] far2l: 2019-12-14 -> 2020-12-30
Date: Mon, 08 Feb 2021 16:15:09 +0000
Message-ID: <108750.rc572174410@nixpkgs.nixlore.dev>
In-Reply-To: <108750.rc572137801@nixpkgs.nixlore.dev>
References: <108750@nixpkgs.nixlore.dev> <108750.rc572137801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108750#discussion_r572174410
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/far2l/default.nix b/pkgs/applications/misc/far2l/default.nix
> @@ -77,9 +67,9 @@ stdenv.mkDerivation rec {
> [...]
>  
>    meta = with lib; {
> -    description = "An orthodox file manager";
> +    description = "Linux port of FAR Manager v2, a program for managing files and archives in Windows operating systems";
>      homepage = "https://github.com/elfmz/far2l";
> -    license = licenses.gpl2;
> +    license = licenses.gpl2Plus; # NOTE: might change in far2l repo soon, check next time
>      maintainers = [ maintainers.volth ];

> What is the policy?

AFAIK, there is no policy. Are you interested in seeing updates in this package and have some context on how the package works? You can add yourself as a maintainer.

The only thing it really changes is that you will receive a notification every time the package is update by someone that is not you, so you can see the changes and review them.
