From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] calls: 0.2.0 -> 0.3.1, callaudiod: 0.0.4 -> 0.1.0
Date: Sun, 14 Mar 2021 04:40:23 +0000
Message-ID: <114879.rc593841280@nixpkgs.nixlore.dev>
In-Reply-To: <114879.rc593832616@nixpkgs.nixlore.dev>
References: <114879@nixpkgs.nixlore.dev> <114879.rc593832616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114879#discussion_r593841280
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/calls/default.nix b/pkgs/applications/networking/calls/default.nix
> @@ -62,17 +68,12 @@ stdenv.mkDerivation rec {
>      xvfb_run
>    ];
>  
> -  mesonFlags = [
> -    # docs fail to build
> -    # https://source.puri.sm/Librem5/calls/issues/99
> -    "-Dgtk_doc=false"

I followed this and enabled the docs. I checked the warnings, it was 43. It also needed glib(gio) to build.
