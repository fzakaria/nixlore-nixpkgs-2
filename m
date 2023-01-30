From: "GenericNerdyUsername" <GenericNerdyUsername@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Add a bunch of riscv-related packages
Date: Mon, 30 Jan 2023 10:53:36 +0000
Message-ID: <213222.rc1090464239@nixpkgs.nixlore.dev>
In-Reply-To: <213222.rc1090096967@nixpkgs.nixlore.dev>
References: <213222@nixpkgs.nixlore.dev> <213222.rc1090096967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213222#discussion_r1090464239
X-GitHub-Login: GenericNerdyUsername
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/riscv-gnu-toolchain/default.nix b/pkgs/development/compilers/riscv-gnu-toolchain/default.nix
> @@ -0,0 +1,125 @@
> [...]
> +  };
> +  glibc = {
> +    url = glibc.src.url;
> +    hash = glibc.src.outputHash;
> +  };
> +  newlib = {
> +    url = newlib.src.url;
> +    hash = "sha256-8pbjcvUTJCJNOHzBFtw3pr05cZh1Z0b5OisC6aXUAVQ=";

The original (newlib/spike/pk).src uses fetchurl, not fetchzip, so its just more convenient
