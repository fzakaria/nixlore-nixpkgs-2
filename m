From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.reproject: 0.7.1 -> 0.8
Date: Fri, 20 May 2022 20:57:26 +0000
Message-ID: <173777.rc878541295@nixpkgs.nixlore.dev>
In-Reply-To: <173777.patch.636eb402801b@nixpkgs.nixlore.dev>
References: <173777@nixpkgs.nixlore.dev> <173777.patch.636eb402801b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173777#discussion_r878541295
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/reproject/default.nix b/pkgs/development/python-modules/reproject/default.nix
> @@ -12,39 +11,55 @@
> [...]
> +    pytest-astropy
> +  ];
>  
>    # Tests must be run in the build directory
>    checkPhase = ''
>      cd build/lib*
>      pytest
>    '';

Please switch to pytestCheckHook and do the cd in preCheck.
