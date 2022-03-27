From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.regex: 2022.3.2 -> 2022.3.15
Date: Sun, 27 Mar 2022 10:26:07 +0000
Message-ID: <165464.rc835885218@nixpkgs.nixlore.dev>
In-Reply-To: <165464.patch.930993f510e1@nixpkgs.nixlore.dev>
References: <165464@nixpkgs.nixlore.dev> <165464.patch.930993f510e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165464#discussion_r835885218
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycep-parser/default.nix b/pkgs/development/python-modules/pycep-parser/default.nix
> @@ -41,7 +41,7 @@ buildPythonPackage rec {
>  
>    postPatch = ''
>      substituteInPlace pyproject.toml \
> -      --replace 'version = "0.3.2-alpha.4"' 'version = "${version}"' \
> +      --replace 'version = "0.3.3-alpha.4"' 'version = "${version}"' \

```suggestion
```
