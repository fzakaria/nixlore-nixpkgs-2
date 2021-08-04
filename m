From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arcan: 0.6.1pre1+unstable=2021-07-10 -> 0.6.1pre1+unstable=2021-07-30
Date: Wed, 04 Aug 2021 14:58:52 +0000
Message-ID: <132261.rc682698992@nixpkgs.nixlore.dev>
In-Reply-To: <132261.patch.2730f105acd2@nixpkgs.nixlore.dev>
References: <132261@nixpkgs.nixlore.dev> <132261.patch.2730f105acd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132261#discussion_r682698992
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/arcan/wrapper.nix b/pkgs/desktops/arcan/wrapper.nix
> @@ -20,9 +20,10 @@ symlinkJoin rec {
> [...]
> -        --set ARCAN_STATEBASEPATH "\$HOME/.arcan/resources/savestates/"
> +        --set ARCAN_SCRIPTPATH "${placeholder "out"}/share/arcan/scripts/"
>      done
>    '';
>  }
>  # TODO: set ARCAN_FONTPATH to a set of fonts that can be provided in a parameter
> +# TODO: set ARCAN_STATEBASEPATH to $HOME/.arcan/resources/savestates/ - possibly
> +# via a suitable script

This should be one line without the extra new line.
