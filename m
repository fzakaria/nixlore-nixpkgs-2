From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmsx: 17.0 -> 18.0
Date: Sat, 30 Jul 2022 01:53:11 +0000
Message-ID: <183867.rc933706403@nixpkgs.nixlore.dev>
In-Reply-To: <183867.rc933706236@nixpkgs.nixlore.dev>
References: <183867@nixpkgs.nixlore.dev> <183867.rc933706236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183867#discussion_r933706403
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/openmsx/default.nix b/pkgs/applications/emulators/openmsx/default.nix
> @@ -73,3 +73,4 @@ stdenv.mkDerivation rec {
>      platforms = platforms.unix;
>    };
>  }
> +# TODO: updater script

The idea is to help r-ryantm, because it doesn't know how to convert the `x_y` to `x.y` automatically.
