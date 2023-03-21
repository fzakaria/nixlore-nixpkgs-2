From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fontconfig: 2.14.0 -> 2.14.2
Date: Tue, 21 Mar 2023 09:53:57 +0000
Message-ID: <222229.rc1143125535@nixpkgs.nixlore.dev>
In-Reply-To: <222229.patch.6d9ff660f5e0@nixpkgs.nixlore.dev>
References: <222229@nixpkgs.nixlore.dev> <222229.patch.6d9ff660f5e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222229#discussion_r1143125535
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fontconfig/default.nix b/pkgs/development/libraries/fontconfig/default.nix
> @@ -14,13 +14,13 @@
> [...]
> +  version = "2.14.2";
>  
>    outputs = [ "bin" "dev" "lib" "out" ]; # $out contains all the config
>  
>    src = fetchurl {
>      url = "https://www.freedesktop.org/software/fontconfig/release/${pname}-${version}.tar.xz";
> -    sha256 = "3L64TJx0u/2xM9U1/hx77cnyIhqNrzkUuYTETFIOm6w=";
> +    sha256 = "sha256-26aVtXvOFQI9LO7e+CBiwrkl5R9dTMSu9zbPE/YKRos=";

Slightly redundant:

```suggestion
    hash = "sha256-26aVtXvOFQI9LO7e+CBiwrkl5R9dTMSu9zbPE/YKRos=";
```
