From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-color-manager: add patch for exiv2 0.28
Date: Mon, 07 Aug 2023 18:34:53 +0000
Message-ID: <247785.rc1286261216@nixpkgs.nixlore.dev>
In-Reply-To: <247785.patch.610dc986d668@nixpkgs.nixlore.dev>
References: <247785@nixpkgs.nixlore.dev> <247785.patch.610dc986d668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247785#discussion_r1286261216
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/core/gnome-color-manager/default.nix b/pkgs/desktops/gnome/core/gnome-color-manager/default.nix
> @@ -28,6 +28,10 @@ stdenv.mkDerivation rec {
>      sha256 = "1vpxa2zjz3lkq9ldjg0fl65db9s6b4kcs8nyaqfz3jygma7ifg3w";
>    };
>  
> +  patches = [
> +    ./exiv2-0.28.patch

Could you please add a comment with a link to the patch source (e.g. upstream MR)?
