From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] applications/development: /s/name/pname&version/
Date: Tue, 15 Jun 2021 01:15:40 +0000
Message-ID: <126894.rc651377660@nixpkgs.nixlore.dev>
In-Reply-To: <126894.patch.6f04cd0e6967@nixpkgs.nixlore.dev>
References: <126894@nixpkgs.nixlore.dev> <126894.patch.6f04cd0e6967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126894#discussion_r651377660
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/gnum4/default.nix b/pkgs/development/tools/misc/gnum4/default.nix
> @@ -6,7 +6,8 @@
> [...]
>  
>  stdenv.mkDerivation {
> -  name = "gnum4-1.4.18";
> +  pname = "gnum4";
> +  version = "1.4.18";
>  
>    src = fetchurl {
>      url = "mirror://gnu/m4/m4-1.4.18.tar.bz2";

```suggestion
    url = "mirror://gnu/m4/m4-${version}.tar.bz2";
```
this is my preferred style to only substitute the version number.
