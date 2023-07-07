From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.service-identity: 21.1.0 -> 23.1.0
Date: Fri, 07 Jul 2023 23:18:46 +0000
Message-ID: <238006.rc1256597641@nixpkgs.nixlore.dev>
In-Reply-To: <238006.patch.ca949f765305@nixpkgs.nixlore.dev>
References: <238006@nixpkgs.nixlore.dev> <238006.patch.ca949f765305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238006#discussion_r1256597641
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/service-identity/default.nix b/pkgs/development/python-modules/service-identity/default.nix
> @@ -3,42 +3,58 @@
> [...]
> +    hash = "sha256-PGDtsDgRwh7GuuM4OuExiy8L4i3Foo+OD0wMrndPkvo=";
>    };
>  
> +  nativeBuildInputs = [
> +    hatch-fancy-pypi-readme
> +    hatch-vcs
> +    hatchling
> +    setuptools

```suggestion
```
not required
