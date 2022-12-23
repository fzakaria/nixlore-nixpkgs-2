From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] make-disk-image: documentation, UEFI variables recording, improved determinism
Date: Fri, 23 Dec 2022 16:03:43 +0000
Message-ID: <207038.rc1056449839@nixpkgs.nixlore.dev>
In-Reply-To: <207038.patch.22adcaa4491d@nixpkgs.nixlore.dev>
References: <207038@nixpkgs.nixlore.dev> <207038.patch.22adcaa4491d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207038#discussion_r1056449839
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-disk-image.nix b/nixos/lib/make-disk-image.nix
> @@ -47,6 +47,18 @@
>  , # Whether to invoke `switch-to-configuration boot` during image creation
>    installBootLoader ? true
>  
> +, # Whether to output have EFIVARS available in $out/efi-vars.fd and use it during disk creation
> +  touchEFIVars ? false
> +
> +, # OVMF firmware derivation, defaults to `pkgs.OVMF.fd`

```suggestion
, # OVMF firmware derivation
```
