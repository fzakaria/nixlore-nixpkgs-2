From: "SamueleFacenda" <SamueleFacenda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xdg-desktop-portal-shana: init at 0.3.9
Date: Tue, 05 Mar 2024 15:02:17 +0000
Message-ID: <253387.rc1512980994@nixpkgs.nixlore.dev>
In-Reply-To: <253387.rc1503841737@nixpkgs.nixlore.dev>
References: <253387@nixpkgs.nixlore.dev> <253387.rc1503841737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253387#discussion_r1512980994
X-GitHub-Login: SamueleFacenda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xdg-desktop-portal-shana/default.nix b/pkgs/development/libraries/xdg-desktop-portal-shana/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +, rustc
> +, git
> +, ninja
> +, cargo
> +, xdg-desktop-portal
> +}:
> +
> +stdenv.mkDerivation rec {

Maybe, but a big part of the installation and configuration is done with meson. I tried but I wasn't able to make the meson shell hooks run from buildRustPackage.
