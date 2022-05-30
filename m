From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Build offline documentation of python3.pkgs.pydantic
Date: Mon, 30 May 2022 01:54:54 +0000
Message-ID: <175349.rc884366073@nixpkgs.nixlore.dev>
In-Reply-To: <175349.patch.d65f2b385a52@nixpkgs.nixlore.dev>
References: <175349@nixpkgs.nixlore.dev> <175349.patch.d65f2b385a52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175349#discussion_r884366073
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydantic/default.nix b/pkgs/development/python-modules/pydantic/default.nix
> @@ -25,6 +38,19 @@ buildPythonPackage rec {
>  
>    nativeBuildInputs = [
>      cython
> +
> +    # dependencies for building documentation
> +    flake8

```suggestion
```
flake8 updates are not going to break that.
