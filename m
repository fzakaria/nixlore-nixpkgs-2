From: "Scriptkiddi" <Scriptkiddi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyprecice: fix typo
Date: Thu, 03 Mar 2022 07:12:34 +0000
Message-ID: <162560.rc818371715@nixpkgs.nixlore.dev>
In-Reply-To: <162560.patch.5c17a8943690@nixpkgs.nixlore.dev>
References: <162560@nixpkgs.nixlore.dev> <162560.patch.5c17a8943690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162560#discussion_r818371715
X-GitHub-Login: Scriptkiddi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyprecice/default.nix b/pkgs/development/python-modules/pyprecice/default.nix
> @@ -15,7 +15,7 @@ buildPythonPackage rec {
>    propagatedBuildInputs = [ numpy mpi4py precice ];
>  
>    doCheck = false; # Disable Test because everything depends on open mpi which requires network.
> -  pythonImportChecks = [ "precice" ];
> +  pythonImportsCheck = [ "precice" ];

```suggestion
```
so this is running the same tests as doCheck, I would suggest to drop it.
