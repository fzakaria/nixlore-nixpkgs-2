From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Wayland miscellany
Date: Wed, 17 Feb 2021 01:03:33 +0000
Message-ID: <113319.rc577249045@nixpkgs.nixlore.dev>
In-Reply-To: <113319.patch.baa730958207@nixpkgs.nixlore.dev>
References: <113319@nixpkgs.nixlore.dev> <113319.patch.baa730958207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113319#discussion_r577249045
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/wl-clipboard/default.nix b/pkgs/tools/wayland/wl-clipboard/default.nix
> @@ -16,10 +23,11 @@ stdenv.mkDerivation rec {
> [...]
> -    license = licenses.gpl3;
> +    description = "Command-line copy/paste utilities for Wayland";
> +    license = licenses.gpl3Plus;
>      maintainers = with maintainers; [ dywedir ];
>      platforms = platforms.linux;
>    };
>  }
> +# TODO: is wayland-protocols a nativeBuildInput or a buildInput?

Is it a binary?
