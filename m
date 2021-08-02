From: "iko-soy" <iko-soy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chia-plotter: init
Date: Mon, 02 Aug 2021 08:39:03 +0000
Message-ID: <132215.rc680782631@nixpkgs.nixlore.dev>
In-Reply-To: <132215.rc680750201@nixpkgs.nixlore.dev>
References: <132215@nixpkgs.nixlore.dev> <132215.rc680750201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132215#discussion_r680782631
X-GitHub-Login: iko-soy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/chia-plotter/default.nix b/pkgs/applications/blockchains/chia-plotter/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +  ];
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  buildInputs = [ libsodium.dev ];
> +
> +  # These flags come from the upstream build script:
> +  # https://github.com/madMAx43v3r/chia-plotter/blob/974d6e5f1440f68c48492122ca33828a98864dfc/make_devel.sh#L7

The only difference between the `devel` and `release` flags is that `devel` doesn't build tests and benchmarks. I didn't invest time into making them work anyway, so building them seems unnecessary.
