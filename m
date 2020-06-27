From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nxpmicro-mfgtools: init at 1.3.191
Date: Sat, 27 Jun 2020 17:54:49 +0000
Message-ID: <91634.rc446550534@nixpkgs.nixlore.dev>
In-Reply-To: <91634.rc446550210@nixpkgs.nixlore.dev>
References: <91634@nixpkgs.nixlore.dev> <91634.rc446550210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91634#discussion_r446550534
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/nxpmicro-mfgtools/default.nix b/pkgs/applications/science/electronics/nxpmicro-mfgtools/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  libzip,
> +  openssl,
> +  pkg-config
> +}:
> +
> +stdenv.mkDerivation rec {
> +  name    = "nxpmicro-mfgtools-1.3.191";
> +  version = "uuu_1.3.191";

According to https://nixos.org/nixpkgs/manual/#sec-using-stdenv , pname will set the name with the right version.
