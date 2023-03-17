From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.adblock: Substitute bogus version
Date: Fri, 17 Mar 2023 21:29:19 +0000
Message-ID: <221719.rc1140726273@nixpkgs.nixlore.dev>
In-Reply-To: <221719.rc1140703926@nixpkgs.nixlore.dev>
References: <221719@nixpkgs.nixlore.dev> <221719.rc1140703926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221719#discussion_r1140726273
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/adblock/default.nix b/pkgs/development/python-modules/adblock/default.nix
> @@ -39,6 +39,11 @@ buildPythonPackage rec {
>      })
>    ];
>  
> +  postPatch = ''
> +    substituteInPlace pyprojec.toml \

Thanks!
