From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] corrscope: 0.8.0 -> 0.8.1
Date: Wed, 28 Sep 2022 19:27:32 +0000
Message-ID: <193339.rc982785574@nixpkgs.nixlore.dev>
In-Reply-To: <193339.rc982767874@nixpkgs.nixlore.dev>
References: <193339@nixpkgs.nixlore.dev> <193339.rc982767874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193339#discussion_r982785574
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/appnope/default.nix b/pkgs/development/python-modules/appnope/default.nix
> @@ -1,21 +1,27 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
>      description = "Disable App Nap on macOS";
> -    homepage    = "https://pypi.python.org/pypi/appnope";
> -    platforms   = lib.platforms.darwin;
> -    license     = lib.licenses.bsd3;
> +    homepage = "https://pypi.python.org/pypi/appnope";

Maybe https://github.com/minrk/appnope while we're at it? pypi is just a package distributor, the homepage button on their page also points to that repo.
