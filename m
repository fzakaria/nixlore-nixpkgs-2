From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.py-sonic: init at 0.7.7
Date: Thu, 01 Oct 2020 03:43:22 +0000
Message-ID: <99219.rc497966948@nixpkgs.nixlore.dev>
In-Reply-To: <99219.r499988486@nixpkgs.nixlore.dev>
References: <99219@nixpkgs.nixlore.dev> <99219.r499988486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99219#discussion_r497966948
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysonic/default.nix b/pkgs/development/python-modules/pysonic/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    homepage = https://github.com/crustymonkey/py-sonic;
> +    description = "A python wrapper library for the Subsonic REST API";
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ ];

When adding a new package, please consider adding yourself as a maintainer.
