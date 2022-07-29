From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.doit: 0.35.0 -> 0.36.0
Date: Fri, 29 Jul 2022 18:26:40 +0000
Message-ID: <183087.rc933524039@nixpkgs.nixlore.dev>
In-Reply-To: <183087.patch.103a3daad7e2@nixpkgs.nixlore.dev>
References: <183087@nixpkgs.nixlore.dev> <183087.patch.103a3daad7e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183087#discussion_r933524039
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/doit-py/default.nix b/pkgs/development/python-modules/doit-py/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    configclass
> +    doit
> +    importlib-metadata
> +    mergedict
> +  ];
> +
> +  checkInputs = [ pyflakes ];
> +

```suggestion
```
we don't want to run linters
