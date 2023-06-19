From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonnet: 2.5.2 -> 3.0.1
Date: Mon, 19 Jun 2023 21:19:07 +0000
Message-ID: <238601.rc1234483641@nixpkgs.nixlore.dev>
In-Reply-To: <238601.patch.6c376a4f8ca7@nixpkgs.nixlore.dev>
References: <238601@nixpkgs.nixlore.dev> <238601.patch.6c376a4f8ca7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238601#discussion_r1234483641
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pythonnet/default.nix b/pkgs/development/python-modules/pythonnet/default.nix
> @@ -1,102 +1,78 @@
> [...]
> +  inherit pname version src;
>  
> -  preConfigure = ''
> -    [ -z "''${dontPlacateNuget-}" ] && placate-nuget.sh
> -    [ -z "''${dontPlacatePaket-}" ] && placate-paket.sh
> +  format = "pyproject";
> +
> +  prePatch = ''

```suggestion
  postPatch = ''
```
