From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kernel: Switch to ZSTD compression & manual-config.nix improvements
Date: Wed, 09 Dec 2020 07:45:32 +0000
Message-ID: <105777.rc539077373@nixpkgs.nixlore.dev>
In-Reply-To: <105777.patch.24506e1fdfcb@nixpkgs.nixlore.dev>
References: <105777@nixpkgs.nixlore.dev> <105777.patch.24506e1fdfcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105777#discussion_r539077373
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
> @@ -1,5 +1,5 @@
>  { buildPackages, runCommand, nettools, bc, bison, flex, perl, rsync, gmp, libmpc, mpfr, openssl
> -, libelf, cpio, elfutils
> +, libelf, cpio, elfutils, zstd

```suggestion
, libelf, cpio, elfutils, zstd, gawk
```
