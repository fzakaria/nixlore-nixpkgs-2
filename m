From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bootstrap-tools-cross: Rename bootstrap file jobs to be more descriptive
Date: Fri, 20 Oct 2023 21:12:06 +0000
Message-ID: <258540.rc1367487906@nixpkgs.nixlore.dev>
In-Reply-To: <258540.patch.1270ef59e9aa@nixpkgs.nixlore.dev>
References: <258540@nixpkgs.nixlore.dev> <258540.patch.1270ef59e9aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258540#discussion_r1367487906
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
> @@ -59,24 +59,24 @@
> [...]
> +      mipsel-linux = import ./bootstrap-files/mipsel-unknown-linux-gnu.nix;
>        mips64el-linux = import
>         (if localSystem.isMips64n32
> -        then ./bootstrap-files/mips64el-n32.nix
> -        else ./bootstrap-files/mips64el.nix);
> -      powerpc64le-linux = import ./bootstrap-files/powerpc64le.nix;
> -      riscv64-linux = import ./bootstrap-files/riscv64.nix;
> +        then ./bootstrap-files/mips64el-unknown-linux-gnuabin32.nix.nix

```suggestion
        then ./bootstrap-files/mips64el-unknown-linux-gnuabin32.nix
```
