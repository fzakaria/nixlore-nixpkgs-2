From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isl_0_20: do not guess -march=/-mtune=
Date: Fri, 09 Apr 2021 10:29:21 +0000
Message-ID: <118870.rc610520334@nixpkgs.nixlore.dev>
In-Reply-To: <118870.rc610400048@nixpkgs.nixlore.dev>
References: <118870@nixpkgs.nixlore.dev> <118870.rc610400048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118870#discussion_r610520334
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/isl/0.20.0.nix b/pkgs/development/libraries/isl/0.20.0.nix
> @@ -10,6 +10,10 @@ stdenv.mkDerivation rec {
> [...]
>  
> +  configureFlags = [
> +    "--with-gcc-arch=generic" # don't guess -march=/mtune=
> +  ];
> +
>    enableParallelBuilding = true;
>  
>    meta = {

I'm quite unsure if I'm in fact the appropriate maintainer here. I'd rather not :)
