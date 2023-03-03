From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] various: (re-)disable introspection if no emulator
Date: Fri, 03 Mar 2023 16:02:35 +0000
Message-ID: <219155.rc1124664160@nixpkgs.nixlore.dev>
In-Reply-To: <219155.rc1123071238@nixpkgs.nixlore.dev>
References: <219155@nixpkgs.nixlore.dev> <219155.rc1123071238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219155#discussion_r1124664160
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/at-spi2-core/default.nix b/pkgs/development/libraries/at-spi2-core/default.nix
> @@ -30,11 +32,13 @@ stdenv.mkDerivation rec {
>    };
>  
>    nativeBuildInputs = [
> +    glib

can't repro `nix build ".#pkgsCross.aarch64-multiplatform.at-spi2-core" ".#at-spi2-core"`
`nix build ".#pkgsCross.aarch64-multiplatform.tracker" ".#tracker"`

 x86_64-linux
