From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydra-check: 1.2.0 -> 1.3.4
Date: Sun, 24 Apr 2022 22:20:39 +0000
Message-ID: <169799.rc857185881@nixpkgs.nixlore.dev>
In-Reply-To: <169799.rc857049971@nixpkgs.nixlore.dev>
References: <169799@nixpkgs.nixlore.dev> <169799.rc857049971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169799#discussion_r857185881
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hydra-check/default.nix b/pkgs/development/python-modules/hydra-check/default.nix
> @@ -2,46 +2,39 @@
> [...]
> -    sha256 = "EegoQ8qTrFGFYbCDsbAOE4Afg9haLjYdC0Cux/yvSk8=";
> +    rev = "v${version}";
> +    sha256 = "sha256-voSbpOPJUPjwzdMLVt2TC/FIi6LKk01PLd/GczOAUR8=";
>    };
>  
> +  nativeBuildInputs = [ poetry-core ];
>    propagatedBuildInputs = [
> -    docopt

builds for me on master
also the processing line is `python3.10-hydra-check> Processing ./hydra_check-1.3.4-py3-none-any.whl`
