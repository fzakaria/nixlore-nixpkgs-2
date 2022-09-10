From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Ninja: reformat expression
Date: Sat, 10 Sep 2022 17:57:17 +0000
Message-ID: <189773.rc967684314@nixpkgs.nixlore.dev>
In-Reply-To: <189773.patch.dee33e8fe394@nixpkgs.nixlore.dev>
References: <189773@nixpkgs.nixlore.dev> <189773.patch.dee33e8fe394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189773#discussion_r967684314
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/ninja/default.nix b/pkgs/development/tools/build-managers/ninja/default.nix
> @@ -1,39 +1,67 @@
> [...]
>    version = "1.11.1";
>  
>    src = fetchFromGitHub {
>      owner = "ninja-build";
>      repo = "ninja";
> -    rev = "v${version}";
> -    sha256 = "sha256-LvV/Fi2ARXBkfyA1paCRmLUwCh/rTyz+tGMg2/qEepI=";
> +    rev = "v${finalAttrs.version}";

```suggestion
    rev = "v${version}";
```
that is not working because of the fixed output derivation
