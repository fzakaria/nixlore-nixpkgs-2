From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lanzaboote-stub: init at 0.3.0
Date: Wed, 25 Oct 2023 13:01:56 +0000
Message-ID: <231951.rc1371726815@nixpkgs.nixlore.dev>
In-Reply-To: <231951.rc1371389746@nixpkgs.nixlore.dev>
References: <231951@nixpkgs.nixlore.dev> <231951.rc1371389746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231951#discussion_r1371726815
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/doubles.nix b/lib/systems/doubles.nix
> @@ -55,7 +55,10 @@ let
>      "wasm64-wasi" "wasm32-wasi"
>  
>      # Windows
> -    "x86_64-windows" "i686-windows"
> +    "aarch64-windows" "x86_64-windows" "i686-windows"
> +
> +    # UEFI
> +    "x86_64-w64-mingw32abiuefi" "aarch64-w64-mingw32abiuefi"

Oh good catch thanks @alyssais.
