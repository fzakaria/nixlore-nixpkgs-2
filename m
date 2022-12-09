From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnome.zenity: relax meta.platforms
Date: Fri, 09 Dec 2022 09:11:36 +0000
Message-ID: <205247.rc1044235944@nixpkgs.nixlore.dev>
In-Reply-To: <205247.patch.b5b79d6a4243@nixpkgs.nixlore.dev>
References: <205247@nixpkgs.nixlore.dev> <205247.patch.b5b79d6a4243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205247#discussion_r1044235944
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/tev/default.nix b/pkgs/applications/graphics/tev/default.nix
> @@ -49,6 +49,7 @@ stdenv.mkDerivation rec {
>      license = licenses.bsd3;
>      platforms = platforms.unix;
>      badPlatforms = [ "aarch64-linux" ]; # fails on Hydra since forever
> +    broken = stdenv.isDarwin; # builds need work

the comment should at least indicate what part and a short extract from the error. Right now it is not very helpfull.
