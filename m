From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uutils-coreutils: 0.0.8 -> 0.0.12
Date: Tue, 25 Jan 2022 09:22:04 +0000
Message-ID: <156634.rc791511628@nixpkgs.nixlore.dev>
In-Reply-To: <156634.patch.b725c5c3f15d@nixpkgs.nixlore.dev>
References: <156634@nixpkgs.nixlore.dev> <156634.patch.b725c5c3f15d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156634#discussion_r791511628
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/uutils-coreutils/default.nix b/pkgs/tools/misc/uutils-coreutils/default.nix
> @@ -12,19 +12,19 @@
> [...]
> +    sha256 = "01zwvadfd570vbsy52svp0vi5r2p873c33vn2h4mr7868myl6q9g";
>    };
>  
>    cargoDeps = rustPlatform.fetchCargoTarball {
>      inherit src;
>      name = "${pname}-${version}";
> -    hash = "sha256:1ynw97dr40yg18jaqgvz3shs0s0j6pvvlkrbka2ganiv8c9fvbyw";
> +    hash = "sha256:19li3gmb5dmrmiiiy9ihr1rl68lz14j2gsgqpjcsn52rkcy17dzh";

```suggestion
    hash = "19li3gmb5dmrmiiiy9ihr1rl68lz14j2gsgqpjcsn52rkcy17dzh";
```
