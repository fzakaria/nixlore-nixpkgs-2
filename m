From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fpattern: init at 1.9
Date: Mon, 03 Jul 2023 02:23:03 +0000
Message-ID: <240569.rc1250054546@nixpkgs.nixlore.dev>
In-Reply-To: <240569.rc1249055299@nixpkgs.nixlore.dev>
References: <240569@nixpkgs.nixlore.dev> <240569.rc1249055299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240569#discussion_r1250054546
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fpattern/default.nix b/pkgs/development/libraries/fpattern/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-/QvMQCmoocaXfDm3/c3IAPyfZqR6d7IiJ9UoFKZTpVI=";
> +  };
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out $dev/include
> +    cp *.c *.h $dev/include

agreed, but it really is [just a handful of .c and .h files](https://github.com/Loadmaster/fpattern). Not even a Makefile.
