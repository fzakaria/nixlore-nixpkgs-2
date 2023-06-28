From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python311Packages.jupyterhub: 1.5.0 -> 4.0.0
Date: Wed, 28 Jun 2023 11:57:29 +0000
Message-ID: <235828.rc1245103589@nixpkgs.nixlore.dev>
In-Reply-To: <235828.patch.e5458c636233@nixpkgs.nixlore.dev>
References: <235828@nixpkgs.nixlore.dev> <235828.patch.e5458c636233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235828#discussion_r1245103589
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/batchspawner/default.nix b/pkgs/development/python-modules/batchspawner/default.nix
> @@ -32,8 +34,9 @@ buildPythonPackage rec {
> [...]
>    meta = with lib; {
>      description = "A spawner for Jupyterhub to spawn notebooks using batch resource managers";
> -    homepage = "https://jupyter.org";
> +    homepage = "https://github.com/jupyterhub/batchspawner";
> +    changelog = "https://github.com/jupyterhub/batchspawner/blob/v${version}/CHANGELOG.md";
>      license = licenses.bsd3;
> -    maintainers = [ maintainers.costrouc ];
> +    maintainers = with maintainers; [ costrouc ];

```suggestion
    maintainers = with maintainers; [ ];
```
that maintainer is rather inactive and I'd rather be honest than to lie about the maintenance of this package
