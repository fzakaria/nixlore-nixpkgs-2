From: "centromere" <centromere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zcash: 5.3.0 -> 5.4.2
Date: Wed, 01 Mar 2023 16:50:33 +0000
Message-ID: <216422.rc1122045183@nixpkgs.nixlore.dev>
In-Reply-To: <216422.rc1120882243@nixpkgs.nixlore.dev>
References: <216422@nixpkgs.nixlore.dev> <216422.rc1120882243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216422#discussion_r1122045183
X-GitHub-Login: centromere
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

`tl-expected` only contains a single header file. It is not a runtime dependency.
