From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter.engine: init
Date: Tue, 24 Jan 2023 17:05:20 +0000
Message-ID: <212328.rc1085628557@nixpkgs.nixlore.dev>
In-Reply-To: <212328.rc1085628058@nixpkgs.nixlore.dev>
References: <212328@nixpkgs.nixlore.dev> <212328.rc1085628058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212328#discussion_r1085628557
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/flutter-engine/package.nix b/pkgs/development/libraries/flutter-engine/package.nix
> @@ -0,0 +1,182 @@
> [...]
> +  '';
> +
> +  ## TODO: add more builds and possibly better cross-compiling
> +  buildPhase = ''
> +    cd $out/lib/flutter/$runtimeMode
> +
> +    echo "Building flatc"
> +    ninja flatc -j$NIX_BUILD_CORES

I've resolved this locally.
