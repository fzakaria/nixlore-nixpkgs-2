From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreboot-toolchain: Init at 4.14
Date: Tue, 21 Sep 2021 19:54:36 +0000
Message-ID: <128592.rc713371962@nixpkgs.nixlore.dev>
In-Reply-To: <128592.patch.f0b20bad9cb4@nixpkgs.nixlore.dev>
References: <128592@nixpkgs.nixlore.dev> <128592.patch.f0b20bad9cb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128592#discussion_r713371962
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/coreboot-toolchain/default.nix b/pkgs/development/tools/misc/coreboot-toolchain/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +    ln -s ${tar_mpfr}		util/crossgcc/tarballs/${tar_name_mpfr}
> +    ln -s ${tar_mpc}		util/crossgcc/tarballs/${tar_name_mpc}
> +    ln -s ${tar_gcc}		util/crossgcc/tarballs/${tar_name_gcc}
> +    ln -s ${tar_binutils}	util/crossgcc/tarballs/${tar_name_binutils}
> +    ln -s ${tar_acpica} 	util/crossgcc/tarballs/${tar_name_acpica}
> +    ln -s ${tar_nasm}		util/crossgcc/tarballs/${tar_name_nasm}
> +    patchShebangs util/genbuild_h/genbuild_h.sh
> +    patchShebangs util/crossgcc/buildgcc

```suggestion
    patchShebangs util/genbuild_h/genbuild_h.sh util/crossgcc/buildgcc
```
