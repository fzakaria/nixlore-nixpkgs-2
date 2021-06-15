From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] applications/development: /s/name/pname&version/
Date: Tue, 15 Jun 2021 01:13:49 +0000
Message-ID: <126894.rc651376952@nixpkgs.nixlore.dev>
In-Reply-To: <126894.patch.6f04cd0e6967@nixpkgs.nixlore.dev>
References: <126894@nixpkgs.nixlore.dev> <126894.patch.6f04cd0e6967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126894#discussion_r651376952
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ocaml/ocamlify/default.nix b/pkgs/development/tools/ocaml/ocamlify/default.nix
> @@ -1,10 +1,11 @@
> [...]
> -  name = "ocamlify-0.0.2";
> +stdenv.mkDerivation rec {
> +  pname = "ocamlify";
> +  version = "0.0.2";
>  
>    src = fetchurl {
> -    url = "http://forge.ocamlcore.org/frs/download.php/1209/ocamlify-0.0.2.tar.gz";
> +    url = "http://forge.ocamlcore.org/frs/download.php/1209/${pname}-${version}.tar.gz";

```suggestion
    url = "https://forge.ocamlcore.org/frs/download.php/1209/${pname}-${version}.tar.gz";
```
