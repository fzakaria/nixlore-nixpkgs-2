From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riscv-gnu-toolchain-*: init at 2023.01.04
Date: Thu, 02 Feb 2023 14:43:01 +0000
Message-ID: <214185.rc1094623169@nixpkgs.nixlore.dev>
In-Reply-To: <214185.patch.2542e05220fd@nixpkgs.nixlore.dev>
References: <214185@nixpkgs.nixlore.dev> <214185.patch.2542e05220fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214185#discussion_r1094623169
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/riscv-gnu-toolchain/default.nix b/pkgs/development/compilers/riscv-gnu-toolchain/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +  pname = "riscv-gnu-toolchain-" + isa;
> +  version = "2023.01.04";
> +
> +  nativeBuildInputs = [ autoconf automake flock curl python3 gawk bison flex texinfo gperf ];
> +  buildInputs = [ libmpc libtool expat.dev gmp.dev mpfr.dev zlib ];
> +  hardeningDisable = [ "format" ];
> +
> +  patches = [ ./nodotgit.patch ];

```suggestion
  patches = [ ./no-dot-git.patch ];
```
