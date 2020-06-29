From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pango: 1.44.7 -> 1.45.3
Date: Mon, 29 Jun 2020 17:44:15 +0000
Message-ID: <91777.rc447143963@nixpkgs.nixlore.dev>
In-Reply-To: <91777.patch.d5673218dfd8@nixpkgs.nixlore.dev>
References: <91777@nixpkgs.nixlore.dev> <91777.patch.d5673218dfd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91777#discussion_r447143963
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pango/default.nix b/pkgs/development/libraries/pango/default.nix
> @@ -9,15 +9,24 @@ with stdenv.lib;
> [...]
>    src = fetchurl {
>      url = "mirror://gnome/sources/${pname}/${stdenv.lib.versions.majorMinor version}/${name}.tar.xz";
> -    sha256 = "07qvxa2sk90chp1l12han6vxvy098mc37sdqcznyywyv2g6bd9b6";
> +    sha256 = "0zg6gvzk227q997jf1c9p7j5ra87nm008hlgq6q8na9xmgmw2x8z";
>    };
>  
> +  patches = [
> +    # Fix issue https://gitlab.gnome.org/GNOME/pango/issues/457

Could you include at least few words describing the issue so that the patch rationale is immediately obvious?
