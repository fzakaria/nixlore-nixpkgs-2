From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hh-suite: init at 3.3.0
Date: Wed, 19 Apr 2023 01:35:02 +0000
Message-ID: <222660.rc1170717396@nixpkgs.nixlore.dev>
In-Reply-To: <222660.rc1170137289@nixpkgs.nixlore.dev>
References: <222660@nixpkgs.nixlore.dev> <222660.rc1170137289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222660#discussion_r1170717396
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/hh-suite/default.nix b/pkgs/applications/science/biology/hh-suite/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    owner = "soedinglab";
> +    repo = "hh-suite";
> +    rev = "v${version}";
> +    hash = "sha256-kjNqJddioCZoh/cZL3YNplweIGopWIGzCYQOnKDqZmw=";
> +  };
> +
> +  nativeBuildInputs = [ cmake xxd ];
> +  cmakeFlags = [ "-DHAVE_SSE2=1" ]

Thanks!
Also, I added the flag for ARM.
