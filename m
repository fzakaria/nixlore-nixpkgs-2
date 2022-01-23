From: "gruve-p" <gruve-p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Groestlcoin: init at 22.0
Date: Sun, 23 Jan 2022 17:13:19 +0000
Message-ID: <156184.rc790305137@nixpkgs.nixlore.dev>
In-Reply-To: <156184.rc790213839@nixpkgs.nixlore.dev>
References: <156184@nixpkgs.nixlore.dev> <156184.rc790213839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156184#discussion_r790305137
X-GitHub-Login: gruve-p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -30153,6 +30153,20 @@ with pkgs;
> [...]
> +  };
> +
> +  groestlcoind = callPackage ../applications/blockchains/groestlcoin {
> +    boost = boost17x;
> +    miniupnpc = miniupnpc_2;
> +    withGui = false;
> +    inherit (darwin) autoSignDarwinBinariesHook;
> +  };

Done
