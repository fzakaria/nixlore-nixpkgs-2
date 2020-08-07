From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.dask-gateway: init at 0.8.0
Date: Fri, 07 Aug 2020 18:12:13 +0000
Message-ID: <94693.rc467195278@nixpkgs.nixlore.dev>
In-Reply-To: <94693.rc466111886@nixpkgs.nixlore.dev>
References: <94693@nixpkgs.nixlore.dev> <94693.rc466111886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94693#discussion_r467195278
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dask-gateway-server/default.nix b/pkgs/development/python-modules/dask-gateway-server/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  '';
> +
> +  # tests not included with sdist and requires cluster for testing
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "A multi-tenant server for securely deploying and managing multiple Dask clusters";
> +    homepage = https://gateway.dask.org/;

done.
