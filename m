From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.types-redis: fix build and add pyopenssl
Date: Wed, 05 Apr 2023 23:00:30 +0000
Message-ID: <221974.rc1159106900@nixpkgs.nixlore.dev>
In-Reply-To: <221974.patch.524715f17bc6@nixpkgs.nixlore.dev>
References: <221974@nixpkgs.nixlore.dev> <221974.patch.524715f17bc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221974#discussion_r1159106900
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/types-redis/default.nix b/pkgs/development/python-modules/types-redis/default.nix
> @@ -13,6 +14,10 @@ buildPythonPackage rec {
>      hash = "sha256-dmAXh1TWCkz6z1sz7gY6oGJTEXkcYgdc2TYTZiej978=";
>    };
>  
> +  propagatedBuildInputs = [
> +    types-pyopenssl

```suggestion
    cryptography
    types-pyopenssl
```
https://github.com/python/typeshed/blob/main/stubs/redis/METADATA.toml
