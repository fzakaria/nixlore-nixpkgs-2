From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gnatboot: 4.1 -> 11.2.0-4
Date: Mon, 11 Jul 2022 17:24:29 +0000
Message-ID: <177579.rc918181891@nixpkgs.nixlore.dev>
In-Reply-To: <177579.patch.4b29b4965423@nixpkgs.nixlore.dev>
References: <177579@nixpkgs.nixlore.dev> <177579.patch.4b29b4965423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177579#discussion_r918181891
X-GitHub-Login: Mindavi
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

Why remove the comment? It's still a hack
