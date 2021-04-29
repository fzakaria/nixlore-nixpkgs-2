From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] sage: 9.2 -> 9.3
Date: Thu, 29 Apr 2021 20:25:37 +0000
Message-ID: <116365.rc623374396@nixpkgs.nixlore.dev>
In-Reply-To: <116365.patch.090165d7c17f@nixpkgs.nixlore.dev>
References: <116365@nixpkgs.nixlore.dev> <116365.patch.090165d7c17f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116365#discussion_r623374396
X-GitHub-Login: timokau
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

This is a 404, the link should be https://www.singular.uni-kl.de/forum/viewtopic.php?f=10&t=2773. I wrote this comment myself in #45439, not sure why the `f=10` is missing.
