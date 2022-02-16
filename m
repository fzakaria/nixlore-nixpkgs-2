From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.aesara: init at 2.4.0
Date: Wed, 16 Feb 2022 11:49:00 +0000
Message-ID: <160155.rc807853905@nixpkgs.nixlore.dev>
In-Reply-To: <160155.patch.312682158485@nixpkgs.nixlore.dev>
References: <160155@nixpkgs.nixlore.dev> <160155.patch.312682158485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160155#discussion_r807853905
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numba-scipy/default.nix b/pkgs/development/python-modules/numba-scipy/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace setup.py --replace "scipy>=0.16,<=1.6.2" "scipy>=0.16,<=1.7.3"
> +  '';
> +
> +  doCheck = true;
> +

```suggestion
```
That is the default.
