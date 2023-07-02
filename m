From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fpattern: init at 1.9
Date: Sun, 02 Jul 2023 01:02:05 +0000
Message-ID: <240569.rc1249055299@nixpkgs.nixlore.dev>
In-Reply-To: <240569.patch.8d88b37bdb37@nixpkgs.nixlore.dev>
References: <240569@nixpkgs.nixlore.dev> <240569.patch.8d88b37bdb37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240569#discussion_r1249055299
X-GitHub-Login: SuperSandro2000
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

Their build system should install this.
