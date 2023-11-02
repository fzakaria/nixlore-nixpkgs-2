From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] salmon: init at 1.10.2
Date: Thu, 02 Nov 2023 21:49:55 +0000
Message-ID: <253179.rc1380818475@nixpkgs.nixlore.dev>
In-Reply-To: <253179.rc1379357464@nixpkgs.nixlore.dev>
References: <253179@nixpkgs.nixlore.dev> <253179.rc1379357464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253179#discussion_r1380818475
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/salmon/package.nix b/pkgs/by-name/sa/salmon/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +    bzip2
> +    cereal_1_3_2
> +    tbb_2021_8
> +    libgff
> +    libstaden-read
> +  ] ++ lib.optionals stdenv.isDarwin [ libiconv ];
> +
> +  nativeBuildInputs = [ cmake boost pkg-config bash curl jemalloc ];

So you moved some stuff from native to regular build inputs, and then set strictDeps to true? What is this sorcery? Do you have any recommended reading for me?
