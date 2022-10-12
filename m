From: "ehllie" <ehllie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fido2luks: 0.2.20 -> 0.2.21
Date: Wed, 12 Oct 2022 11:39:10 +0000
Message-ID: <195645.rc993344992@nixpkgs.nixlore.dev>
In-Reply-To: <195645.patch.fa2021c7b699@nixpkgs.nixlore.dev>
References: <195645@nixpkgs.nixlore.dev> <195645.patch.fa2021c7b699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195645#discussion_r993344992
X-GitHub-Login: ehllie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/fido2luks/default.nix b/pkgs/tools/security/fido2luks/default.nix
> @@ -10,37 +10,28 @@
> [...]
> +  version = "0.2.21";
>  
>    src = fetchFromGitHub {
>      owner = "shimunn";
>      repo = pname;
>      rev = version;
> -    sha256 = "04gl7wn38f42mapmkf026rya668vvhm03yi8iqnz31xgggbr2irm";
> +    sha256 = "sha256-bXwaFiRHURvS5KtTqIj+3GlGNbEulDgMDP51ZiO1w9o=";

I was somewhat under the impression that there was a preference towards using the `hash` attribute over `sha256`. Why not use it here?
```suggestion
    hash = "sha256-bXwaFiRHURvS5KtTqIj+3GlGNbEulDgMDP51ZiO1w9o=";
```
