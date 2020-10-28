From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] julia: init at 1.5
Date: Wed, 28 Oct 2020 16:03:48 +0000
Message-ID: <101933.rc513567577@nixpkgs.nixlore.dev>
In-Reply-To: <101933.patch.3f7c8508930d@nixpkgs.nixlore.dev>
References: <101933@nixpkgs.nixlore.dev> <101933.patch.3f7c8508930d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101933#discussion_r513567577
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9360,6 +9360,13 @@ in
> [...]
>  
> +julia_15 = callPackage ../development/compilers/julia/1.5.nix {
> +    gmp = gmp6;
> +    inherit (darwin.apple_sdk.frameworks) CoreServices ApplicationServices;
> +  };
> +
> +
> +

```suggestion

```
