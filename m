From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] akku: init at 1.1.0
Date: Sun, 29 Aug 2021 13:51:48 +0000
Message-ID: <136096.rc698019771@nixpkgs.nixlore.dev>
In-Reply-To: <136096.patch.55db19965089@nixpkgs.nixlore.dev>
References: <136096@nixpkgs.nixlore.dev> <136096.patch.55db19965089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136096#discussion_r698019771
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/akku/default.nix b/pkgs/tools/package-management/akku/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +      src = ./hardcode-libcurl.patch;
> +      libcurl = "${curl.out}/lib/libcurl${stdenv.hostPlatform.extensions.sharedLibrary}";
> +    })
> +  ];
> +
> +  nativeBuildInputs = [ autoreconfHook pkg-config ];
> +
> +  buildInputs = [ guile ];

are you sure guile is not in  `nativeBuildInputs`?
