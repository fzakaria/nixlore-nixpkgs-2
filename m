From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] skytemple-files: add support for patches
Date: Sat, 12 Jun 2021 20:34:46 +0000
Message-ID: <126676.rc650433872@nixpkgs.nixlore.dev>
In-Reply-To: <126676.patch.f5b6846c21c3@nixpkgs.nixlore.dev>
References: <126676@nixpkgs.nixlore.dev> <126676.patch.f5b6846c21c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126676#discussion_r650433872
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/armips/default.nix b/pkgs/development/compilers/armips/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    repo = "armips";
> +    rev = "v${version}";
> +    sha256 = "sha256-L+Uxww/WtvDJn1xZqoqA6Pkzq/98sy1qTxZbv6eEjbA=";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  installPhase = ''

Please run install hooks, see https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md.
