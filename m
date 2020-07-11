From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.glasgow: unstable-2020-02-08 -> unstable-2020-06-29
Date: Sat, 11 Jul 2020 21:41:41 +0000
Message-ID: <92879.rc453237938@nixpkgs.nixlore.dev>
In-Reply-To: <92879.patch.e8fe2e631f25@nixpkgs.nixlore.dev>
References: <92879@nixpkgs.nixlore.dev> <92879.patch.e8fe2e631f25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92879#discussion_r453237938
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fx2/default.nix b/pkgs/development/python-modules/fx2/default.nix
> @@ -7,15 +7,15 @@
>  , crcmod
>  }:
>  
> -buildPythonPackage {
> +buildPythonPackage rec {
>    pname = "fx2";
> -  version = "unstable-2020-01-25";
> +  version = "v0.9";

```suggestion
  version = "0.9";
```
