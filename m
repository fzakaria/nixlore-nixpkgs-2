From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kamilalisp: 0.2 -> 0.2p
Date: Thu, 29 Jun 2023 14:15:45 +0000
Message-ID: <240284.rc1246684665@nixpkgs.nixlore.dev>
In-Reply-To: <240284.patch.c28fe1ee3fd7@nixpkgs.nixlore.dev>
References: <240284@nixpkgs.nixlore.dev> <240284.patch.c28fe1ee3fd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240284#discussion_r1246684665
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/kamilalisp/default.nix b/pkgs/development/interpreters/kamilalisp/default.nix
> @@ -7,11 +7,11 @@
> [...]
>    name = "kamilalisp";
> -  version = "0.2";
> +  version = "0.2p";
>  
>    src = fetchurl {
> -    url = "https://github.com/kspalaiologos/kamilalisp/releases/download/v${version}o/kamilalisp-${version}.jar";
> -    hash = "sha256-NkRkLcJpar9iHEI+OmgpkYwkwVvU1J7izeBdytwIsdU=";
> +    url = "https://github.com/kspalaiologos/kamilalisp/releases/download/v${version}/kamilalisp-0.2.jar";

```suggestion
    url = "https://github.com/kspalaiologos/kamilalisp/releases/download/v${version}/kamilalisp-${lib.versions.majorMinor version}.jar";
```
