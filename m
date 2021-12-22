From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dm-haiku: init at 0.0.5
Date: Wed, 22 Dec 2021 20:54:04 +0000
Message-ID: <151819.rc774173496@nixpkgs.nixlore.dev>
In-Reply-To: <151819.patch.ab64a1a9cbdd@nixpkgs.nixlore.dev>
References: <151819@nixpkgs.nixlore.dev> <151819.patch.ab64a1a9cbdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151819#discussion_r774173496
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/chex/default.nix b/pkgs/development/python-modules/chex/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    dm-tree
> +    toolz
> +  ];
> +
> +  pythonImportsCheck = [ "chex" ];
> +
> +  meta = with lib; {
> +    description = "Chex is a library of utilities for helping to write JAX code.";

```suggestion
    description = "Python library for helping to write JAX code";
```

see https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#submitting-changes
