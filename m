From: "jthulhu" <jthulhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pharo: old -> 10.0.5
Date: Thu, 03 Aug 2023 04:34:13 +0000
Message-ID: <237892.rc1282631078@nixpkgs.nixlore.dev>
In-Reply-To: <237892.rc1282203753@nixpkgs.nixlore.dev>
References: <237892@nixpkgs.nixlore.dev> <237892.rc1282203753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237892#discussion_r1282631078
X-GitHub-Login: jthulhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/pharo/default.nix b/pkgs/development/pharo/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +    # Necessary to perform the bootstrapping without already having Pharo available.
> +    "-DGENERATED_SOURCE_DIR=."
> +    "-DGENERATE_SOURCES=OFF"
> +    # Prevents CMake from trying to download stuff.
> +    "-DBUILD_BUNDLE=OFF"
> +  ];
> +
> +  installPhase = ''

Done.
