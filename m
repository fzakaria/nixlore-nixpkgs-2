From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] volatility: 2.6.1 -> unstable-2020-12-12, fix the build
Date: Fri, 03 Mar 2023 17:41:45 +0000
Message-ID: <184782.rc1124810100@nixpkgs.nixlore.dev>
In-Reply-To: <184782.patch.835fda8ad8de@nixpkgs.nixlore.dev>
References: <184782@nixpkgs.nixlore.dev> <184782.patch.835fda8ad8de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184782#discussion_r1124810100
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python2-modules/openpyxl/default.nix b/pkgs/development/python2-modules/openpyxl/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    # LICENSE.rst is missing, and setup.cfg currently doesn't contain anything useful anyway
> +    # This should likely be removed in the next update
> +    rm setup.cfg
> +  '';
> +
> +  # Tests are not included in archive.
> +  # https://bitbucket.org/openpyxl/openpyxl/issues/610
> +  doCheck = false;

Why not download from bitbucket instead?
