From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python311Packages.jupyterhub: 1.5.0 -> 4.0.0
Date: Wed, 28 Jun 2023 11:57:41 +0000
Message-ID: <235828.rc1245103772@nixpkgs.nixlore.dev>
In-Reply-To: <235828.patch.a002fa140521@nixpkgs.nixlore.dev>
References: <235828@nixpkgs.nixlore.dev> <235828.patch.a002fa140521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235828#discussion_r1245103772
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jupyterhub-systemdspawner/default.nix b/pkgs/development/python-modules/jupyterhub-systemdspawner/default.nix
> @@ -41,9 +47,14 @@ buildPythonPackage rec {
> [...]
> +  ];
> +
>    meta = with lib; {
>      description = "JupyterHub Spawner using systemd for resource isolation";
>      homepage = "https://github.com/jupyterhub/systemdspawner";
> +    changelog = "https://github.com/jupyterhub/systemdspawner/blob/v${version}/CHANGELOG.md";
>      license = licenses.bsd3;
>      maintainers = with maintainers; [ costrouc ];

```suggestion
    maintainers = with maintainers; [ ];
```
