From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.reedsolo: init at 1.5.4
Date: Sun, 15 Nov 2020 22:33:17 +0000
Message-ID: <103615.rc523824003@nixpkgs.nixlore.dev>
In-Reply-To: <103615.patch.b1dc63d8156a@nixpkgs.nixlore.dev>
References: <103615@nixpkgs.nixlore.dev> <103615.patch.b1dc63d8156a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103615#discussion_r523824003
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/reedsolo/default.nix b/pkgs/development/python-modules/reedsolo/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    owner = "tomerfiliba";
> +    repo = "reedsolomon";
> +    # https://github.com/tomerfiliba/reedsolomon/issues/28
> +    rev = "73926cdf81b39009bd6e46c8d49f3bbc0eaad4e4";
> +    sha256 = "03wrr0c32dsl7h9k794b8fwnyzklvmxgriy49mjvvd3val829cc1";
> +  };
> +
> +  buildInputs = [ cython ];

needs to be executable for cross platform
```suggestion
  nativeBuildInputs = [ cython ];
```
