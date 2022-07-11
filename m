From: "ethindp" <ethindp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gnatboot: 4.1 -> 11.2.0-4
Date: Mon, 11 Jul 2022 20:12:16 +0000
Message-ID: <177579.rc918310542@nixpkgs.nixlore.dev>
In-Reply-To: <177579.rc918181891@nixpkgs.nixlore.dev>
References: <177579@nixpkgs.nixlore.dev> <177579.rc918181891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177579#discussion_r918310542
X-GitHub-Login: ethindp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gnatboot/default.nix b/pkgs/development/compilers/gnatboot/default.nix
> @@ -1,55 +1,51 @@
> [...]
> -    mv $out/bin/gnatgcc_2wrap $out/bin/gnatgcc
> -    ln -s $out/bin/gnatgcc $out/bin/gcc
> +    cp -ar * $out/
>    '';
>  
>    passthru = {
> -    langC = true; # TRICK for gcc-wrapper to wrap it
> +    langC = true;

I've restored it -- point taken.
