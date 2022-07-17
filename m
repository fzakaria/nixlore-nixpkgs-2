From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/99] Fix broken CMake-generated pkg-config files
Date: Sun, 17 Jul 2022 18:50:49 +0000
Message-ID: <172150.rc922881486@nixpkgs.nixlore.dev>
In-Reply-To: <172150.rc889205178@nixpkgs.nixlore.dev>
References: <172150@nixpkgs.nixlore.dev> <172150.rc889205178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172150#discussion_r922881486
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mysocketw/default.nix b/pkgs/development/libraries/mysocketw/default.nix
> @@ -1,10 +1,20 @@
> [...]
>  , openssl
>  , cmake
>  }:
>  
> +let
> +
> +  joinpaths-src = fetchurl {
> +    url = "https://AnotherFoxGuy.com/CMakeCM/modules/JoinPaths.cmake";

done in https://github.com/NixOS/nixpkgs/pull/181875
