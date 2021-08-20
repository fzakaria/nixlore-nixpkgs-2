From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.gudhi: init + several dependencies
Date: Fri, 20 Aug 2021 10:34:51 +0000
Message-ID: <133539.rc692845612@nixpkgs.nixlore.dev>
In-Reply-To: <133539.patch.eb683a5d7753@nixpkgs.nixlore.dev>
References: <133539@nixpkgs.nixlore.dev> <133539.patch.eb683a5d7753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133539#discussion_r692845612
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/POT/default.nix b/pkgs/development/python-modules/POT/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    inherit version;
> +    sha256 = "01mdsiv8rlgqzvm3bds9aj49khnn33i523c2cqqrl10zg742pb6l";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace setup.cfg \
> +      --replace "--cov-report= --cov=ot" \
> +                ""

```suggestion
      --replace "--cov-report= --cov=ot" ""
```
