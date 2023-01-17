From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] rocm-related: implement more derivations
Date: Tue, 17 Jan 2023 16:42:47 +0000
Message-ID: <206995.rc1072447947@nixpkgs.nixlore.dev>
In-Reply-To: <206995.patch.18c88296d0cd@nixpkgs.nixlore.dev>
References: <206995@nixpkgs.nixlore.dev> <206995.patch.18c88296d0cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206995#discussion_r1072447947
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/hip/default.nix b/pkgs/development/compilers/hip/default.nix
> @@ -160,10 +160,26 @@ in stdenv.mkDerivation (finalAttrs: {
> [...]
> +      "803"
> +      "900"
> +      "906"
> +      "908"
> +      "90a"
> +      "1010"
> +      "1012"
> +      "1030"

There is gfx11 as well now (RX 7xxx series). I’m not sure if ROCm supports it already though.
Does this list need to be hardcoded in nix?
