From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.bottombar: init at 1.0
Date: Thu, 29 Jun 2023 11:47:47 +0000
Message-ID: <240337.rc1246511392@nixpkgs.nixlore.dev>
In-Reply-To: <240337.patch.8a05296acc89@nixpkgs.nixlore.dev>
References: <240337@nixpkgs.nixlore.dev> <240337.patch.8a05296acc89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240337#discussion_r1246511392
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nutils/default.nix b/pkgs/development/python-modules/nutils/default.nix
> @@ -5,28 +5,35 @@
> [...]
>      treelog
>      stringly
> +    bottombar
> +  ];
> +
> +  nativeBuildInputs = [
> +    flit-core
>    ];

```suggestion
  nativeBuildInputs = [
    flit-core
  ];

  propagatedBuildInputs = [
    numpy
    treelog
    stringly
    bottombar
  ];
```
