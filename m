From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vpv: init at 0.8.1
Date: Thu, 04 May 2023 15:00:01 +0000
Message-ID: <229180.rc1185151666@nixpkgs.nixlore.dev>
In-Reply-To: <229180.patch.88e57d0bb238@nixpkgs.nixlore.dev>
References: <229180@nixpkgs.nixlore.dev> <229180.patch.88e57d0bb238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229180#discussion_r1185151666
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/vpv/default.nix b/pkgs/applications/graphics/vpv/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +, libjpeg
> +, SDL2
> +, gdal
> +, octave
> +, rustPlatform
> +, cargo
> +}:
> +stdenv.mkDerivation rec {

Just wondering if we shouldn't be using the `finalAttrs` pattern instead of `rec`.

See: https://nixos.org/manual/nixpkgs/unstable/#mkderivation-recursive-attributes
