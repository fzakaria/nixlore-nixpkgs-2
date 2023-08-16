From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] lib.systems.parse: remove now-unnecessary windows hackery
Date: Wed, 16 Aug 2023 13:44:43 +0000
Message-ID: <249090.rc1295941706@nixpkgs.nixlore.dev>
In-Reply-To: <249090.rc1295359969@nixpkgs.nixlore.dev>
References: <249090@nixpkgs.nixlore.dev> <249090.rc1295359969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249090#discussion_r1295941706
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/triples.nix b/lib/tests/triples.nix
> @@ -0,0 +1,157 @@
> [...]
> +
> +    # start with the lists of known possibilities for each field
> +    (_: with lib.systems.parse; {
> +      cpu    = cpuTypes;
> +      vendor = vendors;
> +      kernel = kernels;
> +      abi    = abis;
> +    })

OK yes I agree this is better than going off `examples.nix`!
