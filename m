From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] sage: 9.2 -> 9.3
Date: Thu, 29 Apr 2021 21:56:53 +0000
Message-ID: <116365.rc623429229@nixpkgs.nixlore.dev>
In-Reply-To: <116365.rc623374396@nixpkgs.nixlore.dev>
References: <116365@nixpkgs.nixlore.dev> <116365.rc623374396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116365#discussion_r623429229
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/singular/default.nix b/pkgs/applications/science/math/singular/default.nix
> @@ -85,23 +132,62 @@ stdenv.mkDerivation rec {
> [...]
> +  '' + ''
>      # Make sure patchelf picks up the right libraries
>      rm -rf libpolys factory resources omalloc Singular
>    '';
>  
> +  # singular tests are a bit complicated, see
> +  # https://github.com/Singular/Singular/tree/spielwiese/Tst
> +  # https://www.singular.uni-kl.de/forum/viewtopic.php&t=2773

I guess the forum software was upgraded in the meantime. I actually visited the URL and got the 404, should have updated it myself :)
