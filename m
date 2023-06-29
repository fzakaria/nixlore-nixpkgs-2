From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ja2-stracciatella: 0.17.0 -> 0.19.1
Date: Thu, 29 Jun 2023 16:25:59 +0000
Message-ID: <189074.rc1246869056@nixpkgs.nixlore.dev>
In-Reply-To: <189074.patch.05c16704ee76@nixpkgs.nixlore.dev>
References: <189074@nixpkgs.nixlore.dev> <189074.patch.05c16704ee76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189074#discussion_r1246869056
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/ja2-stracciatella/default.nix b/pkgs/games/ja2-stracciatella/default.nix
> @@ -1,38 +1,71 @@
> [...]
> +  };
>  in
>  stdenv.mkDerivation {
>    pname = "ja2-stracciatella";
>    inherit src version;
>  
> -  nativeBuildInputs = [ cmake python3 ];
> -  buildInputs = [ SDL2 fltk rapidjson gtest ] ++ lib.optionals stdenv.isDarwin [ Carbon Cocoa ];

doesn't this remove darwin support?
