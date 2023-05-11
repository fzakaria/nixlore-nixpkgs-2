From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.py-sr25519-bindings: 0.2.0 -> unstable-2023-03-15
Date: Thu, 11 May 2023 08:57:01 +0000
Message-ID: <231103.rc1190856996@nixpkgs.nixlore.dev>
In-Reply-To: <231103.rc1190698980@nixpkgs.nixlore.dev>
References: <231103@nixpkgs.nixlore.dev> <231103.rc1190698980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231103#discussion_r1190856996
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py-sr25519-bindings/default.nix b/pkgs/development/python-modules/py-sr25519-bindings/default.nix
> @@ -11,26 +11,24 @@
> [...]
>    };
>  
> -  cargoDeps = rustPlatform.importCargoLock {
> -    lockFile = ./Cargo.lock;
> +  cargoDeps = rustPlatform.fetchCargoTarball {
> +    inherit src;
> +    name = "${pname}-${version}";
> +    hash = "sha256-MwJr6D1akKc+ImCTn4fj8fRuL+PdCmv39usMmcEvPa0=";

```suggestion
    hash = "sha256-7fDlEYWOiRVpG3q0n3ZSS1dfNCOh0/4pX/PbcDBvoMI=";
```
