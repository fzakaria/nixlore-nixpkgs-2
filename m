From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinycc: 0.9.27 -> unstable-2021-10-09
Date: Mon, 11 Oct 2021 14:25:37 +0000
Message-ID: <141201.rc726167247@nixpkgs.nixlore.dev>
In-Reply-To: <141201.patch.5ec9a816d280@nixpkgs.nixlore.dev>
References: <141201@nixpkgs.nixlore.dev> <141201.patch.5ec9a816d280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141201#discussion_r726167247
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/tinycc/default.nix b/pkgs/development/compilers/tinycc/default.nix
> @@ -1,36 +1,36 @@
> [...]
>  
>    hardeningDisable = [ "fortify" ];
>  
> -  enableParallelBuilding = true;
> -
>    postPatch = ''
>      substituteInPlace "texi2pod.pl" \
>        --replace "/usr/bin/perl" "${perl}/bin/perl"

Why is that not patchShebang?
