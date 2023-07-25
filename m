From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.orange3: init at 3.35.0
Date: Tue, 25 Jul 2023 17:14:36 +0000
Message-ID: <241537.rc1273859557@nixpkgs.nixlore.dev>
In-Reply-To: <241537.patch.42d69013ec63@nixpkgs.nixlore.dev>
References: <241537@nixpkgs.nixlore.dev> <241537.patch.42d69013ec63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241537#discussion_r1273859557
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/orange3/default.nix b/pkgs/development/python-modules/orange3/default.nix
> @@ -0,0 +1,168 @@
> [...]
> +    orange-widget-base
> +    keyrings-alt
> +    pyyaml
> +    baycomp
> +  ];
> +
> +  # FIXME: ImportError: cannot import name '_variable' from partially initialized module 'Orange.data' (most likely due to a circular import) (/build/source/Orange/data/__init__.py)
> +  dontCheck = true;

```suggestion
  doCheck = true;
```
