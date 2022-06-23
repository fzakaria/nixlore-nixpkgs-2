From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openwebrx: 1.1.0 -> 1.2.0
Date: Thu, 23 Jun 2022 12:05:30 +0000
Message-ID: <178336.rc904936759@nixpkgs.nixlore.dev>
In-Reply-To: <178336.patch.9123ed5f368b@nixpkgs.nixlore.dev>
References: <178336@nixpkgs.nixlore.dev> <178336.patch.9123ed5f368b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178336#discussion_r904936759
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydigiham/default.nix b/pkgs/development/python-modules/pydigiham/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  propagatedBuildInputs = [ digiham ];
> +  buildInputs = [ codecserver pycsdr ];
> +  # make pycsdr header files available
> +  preBuild = ''
> +    ln -s ${pycsdr}/include/${python.libPrefix}/pycsdr src/pycsdr
> +  '';
> +

```suggestion

  # has no tests
  doCheck = false;

```
