From: "shanesveller" <shanesveller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nushell: 0.65.0 -> 0.67.0
Date: Fri, 05 Aug 2022 12:49:43 +0000
Message-ID: <183712.rc938779590@nixpkgs.nixlore.dev>
In-Reply-To: <183712.rc934043928@nixpkgs.nixlore.dev>
References: <183712@nixpkgs.nixlore.dev> <183712.rc934043928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183712#discussion_r938779590
X-GitHub-Login: shanesveller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/nushell/default.nix b/pkgs/shells/nushell/default.nix
> @@ -21,32 +21,19 @@
> [...]
> -  '';
> +  cargoSha256 = "sha256-KRkPVemgK7RDWJi4TqHNqZLwpwUkx+K15u52Do+pqik=";
> +
> +  # enable pkg-config feature of zstd
> +  cargoPatches = [ ./zstd-pkg-config.patch ];
>  
>    nativeBuildInputs = [ pkg-config ]
>      ++ lib.optionals (withExtraFeatures && stdenv.isLinux) [ python3 ];

Thanks for all of your help!
