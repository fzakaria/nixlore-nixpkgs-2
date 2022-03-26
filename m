From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dask-yarn: init at 0.9
Date: Sat, 26 Mar 2022 14:56:27 +0000
Message-ID: <165226.rc835773702@nixpkgs.nixlore.dev>
In-Reply-To: <165226.patch.28994abc0fd7@nixpkgs.nixlore.dev>
References: <165226@nixpkgs.nixlore.dev> <165226.patch.28994abc0fd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165226#discussion_r835773702
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dask-yarn/default.nix b/pkgs/development/python-modules/dask-yarn/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    distributed
> +    dask
> +    grpcio
> +    skein
> +  ];
> +
> +  checkInputs = [ pytestCheckHook ];
> +  preCheck = "export HOME=$TMPDIR";

```suggestion
  preCheck = ''
    export HOME=$TMPDIR
  '';
```
