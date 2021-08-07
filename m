From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [WIP] fragments: init at 2.0-unstable
Date: Sat, 07 Aug 2021 10:33:02 +0000
Message-ID: <132819.rc684616419@nixpkgs.nixlore.dev>
In-Reply-To: <132819.patch.667abc6bdfbb@nixpkgs.nixlore.dev>
References: <132819@nixpkgs.nixlore.dev> <132819.patch.667abc6bdfbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132819#discussion_r684616419
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/dht/default.nix b/pkgs/development/libraries/dht/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    cmake
> +  ];
> +
> +  #installPhase = ''
> +  #  mkdir -p $out/lib $out/include/dht
> +  #  cp dht.a dht.so $out/lib/
> +  #  cp *.h $out/include/dht/
> +  #'';

What is with this?
