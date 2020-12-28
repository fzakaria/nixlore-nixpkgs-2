From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] transition from paperspace to gradient
Date: Mon, 28 Dec 2020 02:07:40 +0000
Message-ID: <103841.rc549191393@nixpkgs.nixlore.dev>
In-Reply-To: <103841.patch.2c906fcd3fdf@nixpkgs.nixlore.dev>
References: <103841@nixpkgs.nixlore.dev> <103841.patch.2c906fcd3fdf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103841#discussion_r549191393
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/marshmallow/default.nix b/pkgs/development/python-modules/marshmallow/default.nix
> @@ -1,27 +1,31 @@
> [...]
> +  pythonImportCheck = [ "marshmallow" ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/marshmallow-code/marshmallow";
> +    description = ''
> +      A lightweight library for converting complex objects to and from
> +      simple Python datatypes.
> +    '';

```suggestion
    description = "lightweight library for converting complex objects to and from simple Python datatypes";
```
