From: "teor2345" <teor2345@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zcash: 5.3.0 -> 5.4.2
Date: Tue, 21 Mar 2023 04:46:17 +0000
Message-ID: <216422.rc1142886197@nixpkgs.nixlore.dev>
In-Reply-To: <216422.rc1120882243@nixpkgs.nixlore.dev>
References: <216422@nixpkgs.nixlore.dev> <216422.rc1120882243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216422#discussion_r1142886197
X-GitHub-Login: teor2345
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/zcash/default.nix b/pkgs/applications/blockchains/zcash/default.nix
> @@ -20,9 +20,9 @@ rustPlatform.buildRustPackage.override { inherit stdenv; } rec {
>        --replace "linker = \"aarch64-linux-gnu-gcc\"" ""
>    '';
>  
> -  cargoHash = "sha256-6uhtOaBsgMw59Dy6yivZYUEWDsYfpInA7VmJrqxDS/4=";
> +  cargoHash = "sha256-/KBgUrvxfGlbY+9XVYASwYZUxbhW5q43NTBsvUZSkuo=";
>  
> -  nativeBuildInputs = [ autoreconfHook cargo cxx-rs hexdump makeWrapper pkg-config ];
> +  nativeBuildInputs = [ autoreconfHook cargo cxx-rs git hexdump makeWrapper pkg-config tl-expected ];

I fixed this in the latest PR update.
