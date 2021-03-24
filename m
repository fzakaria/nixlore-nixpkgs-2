From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] GNOME 40 fixups
Date: Wed, 24 Mar 2021 23:35:18 +0000
Message-ID: <117535.rc600942639@nixpkgs.nixlore.dev>
In-Reply-To: <117535.patch.4232944c9a2c@nixpkgs.nixlore.dev>
References: <117535@nixpkgs.nixlore.dev> <117535.patch.4232944c9a2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117535#discussion_r600942639
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/core/gnome-session/default.nix b/pkgs/desktops/gnome-3/core/gnome-session/default.nix
> @@ -22,12 +22,6 @@ stdenv.mkDerivation rec {
>        grep = "${gnugrep}/bin/grep";
>        bash = "${bash}/bin/bash";
>      })
> -    # Fixes 2 minute delay at poweroff.
> -    # https://gitlab.gnome.org/GNOME/gnome-session/issues/74
> -    (fetchpatch {

Please remove fetchpatch from inputs.
