From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tribler: 7.4.4 -> 7.10.0
Date: Wed, 03 Nov 2021 04:38:34 +0000
Message-ID: <128145.rc741615798@nixpkgs.nixlore.dev>
In-Reply-To: <128145.rc659191551@nixpkgs.nixlore.dev>
References: <128145@nixpkgs.nixlore.dev> <128145.rc659191551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128145#discussion_r741615798
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -9030,6 +9038,10 @@ in {
>  
>    weasyprint = callPackage ../development/python-modules/weasyprint { };
>  
> +  webargs = callPackage ../development/python-modules/webargs { };
> +
> +  webargs5 = callPackage ../development/python-modules/webargs/5.nix { };

Another way would be callPackage as overrideAttrs doesn't work too well with python modules
