From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update libjxl dependencies, fix static compilation
Date: Sat, 25 Jun 2022 22:09:01 +0000
Message-ID: <179102.rc906728785@nixpkgs.nixlore.dev>
In-Reply-To: <179102.patch.28ced3657ee4@nixpkgs.nixlore.dev>
References: <179102@nixpkgs.nixlore.dev> <179102.patch.28ced3657ee4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179102#discussion_r906728785
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openexr/3.nix b/pkgs/development/libraries/openexr/3.nix
> @@ -9,32 +9,26 @@
> [...]
>      repo = "openexr";
>      rev = "v${version}";
> -    sha256 = "sha256-Bi6yTcZBWTsWWMm3A7FVYblvSXKLSkHmhGvpNYGiOzE=";
> +    sha256 = "sha256-mmzrMCYyAAa1z8fLZVbaTL1TZzdRaRTLgK+wzPuH4tg=";
>    };
>  
> -  patches = [
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
