From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jsonschema: 3.2.0 -> 4.3.3
Date: Wed, 12 Jan 2022 11:13:38 +0000
Message-ID: <154672.rc782966610@nixpkgs.nixlore.dev>
In-Reply-To: <154672.patch.90dddc2facb9@nixpkgs.nixlore.dev>
References: <154672@nixpkgs.nixlore.dev> <154672.patch.90dddc2facb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154672#discussion_r782966610
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jsonschema/default.nix b/pkgs/development/python-modules/jsonschema/default.nix
> @@ -1,38 +1,59 @@
> [...]
> +  format = "pyproject";
> +
> +  disabled = pythonOlder "3.7";
>  
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "c8a85b28d377cc7737e46e2d9f2b4f44ee3c0e1deac6bf46ddefc7187d30797a";
> +    hash = "sha256-yKhbKNN3zHc35G4tnytPRO48Dh3qxr9G3e/HGH0weXo=";

This checksum doesn't work for me.

```suggestion
    sha256 = "1phazxdpxf4agfl9nfalmdbgd1mmg7pch5axcfpyilay177d847j";
```
