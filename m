From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.sfepy: 2019.4 -> 2020.4
Date: Sat, 27 Feb 2021 08:54:59 +0000
Message-ID: <114501.rc584092214@nixpkgs.nixlore.dev>
In-Reply-To: <114501.patch.ed626755b21e@nixpkgs.nixlore.dev>
References: <114501@nixpkgs.nixlore.dev> <114501.patch.ed626755b21e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114501#discussion_r584092214
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/meshio/default.nix b/pkgs/development/python-modules/meshio/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    netcdf4
> +    h5py
> +  ];
> +
> +  checkInputs = [
> +    exdown
> +    pytestCheckHook
> +  ];

```suggestion
  ];
  
  pythonImportsCheck = [ "meshio" ];
```
