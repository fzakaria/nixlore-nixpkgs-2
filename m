From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] minimal-bootstrap: make sources a non-tarballs.nixos.org FOD
Date: Mon, 19 Jun 2023 03:04:54 +0000
Message-ID: <238357.rc1233476202@nixpkgs.nixlore.dev>
In-Reply-To: <238357.patch.c8080b06a945@nixpkgs.nixlore.dev>
References: <238357@nixpkgs.nixlore.dev> <238357.patch.c8080b06a945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238357#discussion_r1233476202
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/make-bootstrap-sources.nix b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/make-bootstrap-sources.nix
> @@ -9,23 +8,30 @@
>  #
>  # To build:
>  #
> -#   nix-build pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/make-bootstrap-sources.nix
> +#   nix-build '<nixpkgs>' -A minimal-bootstrap-sources

Please change this to the new way of updating the narball hash :)
