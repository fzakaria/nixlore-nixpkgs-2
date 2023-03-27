From: "GenericNerdyUsername" <GenericNerdyUsername@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riscv-gnu-toolchain-*: init at 2023.01.04
Date: Mon, 27 Mar 2023 08:53:12 +0000
Message-ID: <214185.rc1148996343@nixpkgs.nixlore.dev>
In-Reply-To: <214185.rc1094621807@nixpkgs.nixlore.dev>
References: <214185@nixpkgs.nixlore.dev> <214185.rc1094621807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214185#discussion_r1148996343
X-GitHub-Login: GenericNerdyUsername
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/riscv-gnu-toolchain/default.nix b/pkgs/development/compilers/riscv-gnu-toolchain/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +  glibc = glibc.src;
> +  newlib = newlib.src;
> +  gdb = gdb.src;
> +  qemu = qemu.src;
> +  musl = musl.src;
> +  spike = spike.src;
> +  pk = riscv-pk.src;
> +}

Is there a better mechanism, or is the ability to change the sources uneeded?
