From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome.pomodoro: 20.0 -> 21.1
Date: Mon, 09 May 2022 09:43:49 +0000
Message-ID: <172147.rc867830230@nixpkgs.nixlore.dev>
In-Reply-To: <172147.patch.95189db00d84@nixpkgs.nixlore.dev>
References: <172147@nixpkgs.nixlore.dev> <172147.patch.95189db00d84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172147#discussion_r867830230
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/misc/pomodoro/default.nix b/pkgs/desktops/gnome/misc/pomodoro/default.nix
> @@ -40,13 +41,6 @@ stdenv.mkDerivation rec {
>        src = ./fix-schema-path.patch;
>        inherit pname version;
>      })
> -
> -    # Fix error reporting code.
> -    # https://github.com/gnome-pomodoro/gnome-pomodoro/pull/591
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
