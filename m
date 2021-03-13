From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: unzip buildInputs to nativeBuildInputs (2)
Date: Sat, 13 Mar 2021 18:21:19 +0000
Message-ID: <115228.rc593783785@nixpkgs.nixlore.dev>
In-Reply-To: <115228.patch.4f0cdb68d772@nixpkgs.nixlore.dev>
References: <115228@nixpkgs.nixlore.dev> <115228.patch.4f0cdb68d772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115228#discussion_r593783785
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi/default.nix b/pkgs/applications/video/kodi/default.nix
> @@ -177,7 +177,7 @@ in stdenv.mkDerivation {
>        libogg libvorbis flac libxslt systemd
>        lzo libcdio libmodplug libass libbluray
>        sqlite libmysqlclient avahi lame
> -      curl bzip2 zip unzip glxinfo
> +      curl bzip2 zip glxinfo

Looks like this has not been removed from the argument list.
