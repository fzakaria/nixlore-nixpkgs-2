From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.molecule{,-docker}: init
Date: Wed, 22 Sep 2021 13:08:04 +0000
Message-ID: <138849.rc713923427@nixpkgs.nixlore.dev>
In-Reply-To: <138849.patch.269aa320000b@nixpkgs.nixlore.dev>
References: <138849@nixpkgs.nixlore.dev> <138849.patch.269aa320000b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138849#discussion_r713923427
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/molecule-docker/default.nix b/pkgs/development/python-modules/molecule-docker/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    requests
> +  ];
> +
> +  nativeBuildInputs = [
> +    setuptools-scm
> +  ];
> +
> +  checkPhase = "true";

```suggestion
  dontCheck = false;
```

Why are those disabled? Please add an pythonImportsCheck instead.
