From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildOcaml: rename `name` to `pname`
Date: Mon, 01 Nov 2021 15:14:23 +0000
Message-ID: <143994.rc740291631@nixpkgs.nixlore.dev>
In-Reply-To: <143994.patch.e601787f7ef1@nixpkgs.nixlore.dev>
References: <143994@nixpkgs.nixlore.dev> <143994.patch.e601787f7ef1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143994#discussion_r740291631
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/janestreet/js-build-tools.nix b/pkgs/development/ocaml-modules/janestreet/js-build-tools.nix
> @@ -1,13 +1,13 @@
> [...]
> +  pname = "js-build-tools";
>    version = "113.33.06";
>  
>    minimumSupportedOcamlVersion = "4.02";
>  
>    src = fetchurl {
> -    url = "https://github.com/janestreet/${name}/archive/${version}.tar.gz";
> +    url = "https://github.com/janestreet/${pname}/archive/${version}.tar.gz";

```suggestion
    url = "https://github.com/janestreet/js-build-tools/archive/${version}.tar.gz";
```
