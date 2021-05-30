From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwup: fix darwin build
Date: Sun, 30 May 2021 02:08:13 +0000
Message-ID: <124868.rc642006449@nixpkgs.nixlore.dev>
In-Reply-To: <124868.patch.dd3fac876151@nixpkgs.nixlore.dev>
References: <124868@nixpkgs.nixlore.dev> <124868.patch.dd3fac876151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124868#discussion_r642006449
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/xdelta/default.nix b/pkgs/tools/compression/xdelta/default.nix
> @@ -56,6 +56,6 @@ in stdenv.mkDerivation rec {
>      '';
>      homepage = "http://xdelta.org/";
>      license = licenses.gpl2Plus;
> -    platforms = platforms.linux;
> +    platforms = platforms.unix;

Please put this into an extra commit for xdelta.
