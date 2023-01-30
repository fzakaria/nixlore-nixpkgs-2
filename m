From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Add a bunch of riscv-related packages
Date: Mon, 30 Jan 2023 10:55:02 +0000
Message-ID: <213222.rc1090465745@nixpkgs.nixlore.dev>
In-Reply-To: <213222.rc1090096967@nixpkgs.nixlore.dev>
References: <213222@nixpkgs.nixlore.dev> <213222.rc1090096967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213222#discussion_r1090465745
X-GitHub-Login: NickCao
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

However the url could change as the versions are updated, these override would slowly rotten.
