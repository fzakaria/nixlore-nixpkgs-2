From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.nix-prefetch-github: 4.0.4 -> 5.0.1
Date: Sun, 02 Jan 2022 20:25:55 +0000
Message-ID: <153227.rc777250530@nixpkgs.nixlore.dev>
In-Reply-To: <153227.patch.b704d85cce2b@nixpkgs.nixlore.dev>
References: <153227@nixpkgs.nixlore.dev> <153227.patch.b704d85cce2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153227#discussion_r777250530
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nix-prefetch-github/default.nix b/pkgs/development/python-modules/nix-prefetch-github/default.nix
> @@ -1,38 +1,30 @@
> [...]
> +  checkInputs = [ git ];
>  
> +  checkPhase = ''
> +    python -m unittest discover
> +  '';
>    # ignore tests which are impure
> -  disabledTests = [ "network" "requires_nix_build" ];
> +  DISABLED_TESTS = "network requires_nix_build";

https://github.com/seppeljordan/nix-prefetch-github#development-environment
