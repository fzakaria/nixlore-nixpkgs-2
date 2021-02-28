From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Cinnamon v4.8
Date: Sun, 28 Feb 2021 05:15:17 +0000
Message-ID: <112147.rc584235869@nixpkgs.nixlore.dev>
In-Reply-To: <112147.rc571660372@nixpkgs.nixlore.dev>
References: <112147@nixpkgs.nixlore.dev> <112147.rc571660372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112147#discussion_r584235869
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/cinnamon-control-center/default.nix b/pkgs/desktops/cinnamon/cinnamon-control-center/default.nix
> @@ -78,36 +77,34 @@ stdenv.mkDerivation rec {
> [...]
>  
>    preBuild = ''
>      mkdir -p $out/share/cinnamon-control-center/
>      ln -s $PWD/panels/datetime $out/share/cinnamon-control-center/
>    '';
>  
> +  mesonFlags = [
> +    "-Dc_args=-I${glib.dev}/include/gio-unix-2.0"

addded https://github.com/NixOS/nixpkgs/issues/36468#issuecomment-559626099
