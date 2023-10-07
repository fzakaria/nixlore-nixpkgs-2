From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] u-boot: 2023.07.02 -> 2023.10
Date: Sat, 07 Oct 2023 20:12:38 +0000
Message-ID: <258701.rc1349569391@nixpkgs.nixlore.dev>
In-Reply-To: <258701.patch.6a12107f231b@nixpkgs.nixlore.dev>
References: <258701@nixpkgs.nixlore.dev> <258701.patch.6a12107f231b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258701#discussion_r1349569391
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
> @@ -48,7 +47,8 @@ let
>      src = if src == null then defaultSrc else src;
>  
>      patches = [
> -      ./0001-configs-rpi-allow-for-bigger-kernels.patch
> +      ./0001-rpi.env-allow-for-bigger-kernels.patch
> +      ./0002-rpi.env-try-to-boot-from-mmc0-first.patch

To keep track of this new situation.

```suggestion
      # https://patchwork.ozlabs.org/project/uboot/patch/20231007155535.1699567-1-benwolsieffer@gmail.com/
      ./0002-rpi.env-try-to-boot-from-mmc0-first.patch
```
