From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.argon2-cffi: 21.3.0 -> 23.1.0, cleanup
Date: Sat, 02 Sep 2023 02:37:57 +0000
Message-ID: <252834.rc1313697985@nixpkgs.nixlore.dev>
In-Reply-To: <252834.patch.b55e27cc5c8f@nixpkgs.nixlore.dev>
References: <252834@nixpkgs.nixlore.dev> <252834.patch.b55e27cc5c8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252834#discussion_r1313697985
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/argon2-cffi-bindings/default.nix b/pkgs/development/python-modules/argon2-cffi-bindings/default.nix
> @@ -14,14 +15,19 @@ buildPythonPackage rec {
> [...]
> +    cffi
>    ];
>  
>    propagatedBuildInputs = [
>      cffi
>    ];
>  
> +  ARGON2_CFFI_USE_SYSTEM = 1;

```suggestion
  env.ARGON2_CFFI_USE_SYSTEM = 1;
```
