From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pyscf: 1.7.6.post1 -> 2.0.1
Date: Tue, 09 Nov 2021 16:28:57 +0000
Message-ID: <144253.rc745794267@nixpkgs.nixlore.dev>
In-Reply-To: <144253.patch.a6a5114653c9@nixpkgs.nixlore.dev>
References: <144253@nixpkgs.nixlore.dev> <144253.patch.a6a5114653c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144253#discussion_r745794267
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/polarizationsolver/default.nix b/pkgs/development/python-modules/polarizationsolver/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    scipy
> +    periodictable
> +  ];
> +
> +  checkInputs = [ fields ];
> +
> +  pythonImportsCheck = [ "polarizationsolver" ];
> +  doCheck = true;

```suggestion
```
doCheck = true is default. Does it need ``pytestCheckHook``? I think otherwise it runs the deprecated ``setup.py test``
