From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.autofaiss: 2.15.3 -> 2.15.4
Date: Sun, 25 Dec 2022 18:49:31 +0000
Message-ID: <207686.rc1056987047@nixpkgs.nixlore.dev>
In-Reply-To: <207686.patch.5c39d7268ca4@nixpkgs.nixlore.dev>
References: <207686@nixpkgs.nixlore.dev> <207686.patch.5c39d7268ca4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207686#discussion_r1056987047
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/autofaiss/default.nix b/pkgs/development/python-modules/autofaiss/default.nix
> @@ -38,9 +44,18 @@ buildPythonPackage rec {
> [...]
>  
> -  propagatedBuildInputs = [ embedding-reader fsspec numpy faiss fire pyarrow ];
> +  propagatedBuildInputs = [
> +    embedding-reader
> +    fsspec
> +    numpy
> +    faiss
> +    fire

```
ERROR: Could not find a version that satisfies the requirement fire<0.5.0,>=0.4.0 (from autofaiss) (from versions: none)
ERROR: No matching distribution found for fire<0.5.0,>=0.4.0
```
