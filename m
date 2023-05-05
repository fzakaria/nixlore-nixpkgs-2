From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.debugpy: increase timeouts on tests
Date: Fri, 05 May 2023 14:20:35 +0000
Message-ID: <230112.rc1186156975@nixpkgs.nixlore.dev>
In-Reply-To: <230112.patch.c65b4ec1cf55@nixpkgs.nixlore.dev>
References: <230112@nixpkgs.nixlore.dev> <230112.patch.c65b4ec1cf55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230112#discussion_r1186156975
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/debugpy/default.nix b/pkgs/development/python-modules/debugpy/default.nix
> @@ -90,7 +90,11 @@ buildPythonPackage rec {
>      requests
>    ];
>  
> -  preCheck = lib.optionalString (stdenv.isDarwin && stdenv.isAarch64) ''
> +  preCheck = ''

Consider linking to your upstream PR in a comment?
