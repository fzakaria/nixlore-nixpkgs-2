From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/osk-sdl: init
Date: Wed, 09 Nov 2022 08:46:56 +0000
Message-ID: <184833.rc1017631393@nixpkgs.nixlore.dev>
In-Reply-To: <184833.patch.31e5449d2a17@nixpkgs.nixlore.dev>
References: <184833@nixpkgs.nixlore.dev> <184833.patch.31e5449d2a17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184833#discussion_r1017631393
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/osk-sdl/default.nix b/pkgs/tools/misc/osk-sdl/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +, pkg-config
> +, scdoc
> +, SDL2
> +, SDL2_ttf
> +}:
> +stdenv.mkDerivation rec {
> +  pname = "osk-sdl";
> +  version = "0.67";

A newer version, 0.67.1, is already available, maybe you could update this.
