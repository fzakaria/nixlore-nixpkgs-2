From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] development: /s/name/pname&version/
Date: Tue, 29 Jun 2021 23:20:44 +0000
Message-ID: <127003.rc661025816@nixpkgs.nixlore.dev>
In-Reply-To: <127003.patch.58a2d4b666be@nixpkgs.nixlore.dev>
References: <127003@nixpkgs.nixlore.dev> <127003.patch.58a2d4b666be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127003#discussion_r661025816
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boolstuff/default.nix b/pkgs/development/libraries/boolstuff/default.nix
> @@ -3,10 +3,11 @@
> [...]
>  stdenv.mkDerivation rec {
> -  name = "boolstuff-0.1.16";
> +  pname = "boolstuff";
> +  version = "0.1.16";
>  
>    src = fetchurl {
> -    url = "${baseurl}/${name}.tar.gz";
> +    url = "${baseurl}/${pname}-${version}.tar.gz";

```suggestion
    url = "https://perso.b2b2c.ca/~sarrazip/dev/${pname}-${version}.tar.gz";
```
