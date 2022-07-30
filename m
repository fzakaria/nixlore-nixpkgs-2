From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmsx: 17.0 -> 18.0
Date: Sat, 30 Jul 2022 01:51:27 +0000
Message-ID: <183867.rc933706236@nixpkgs.nixlore.dev>
In-Reply-To: <183867.patch.3cd154051017@nixpkgs.nixlore.dev>
References: <183867@nixpkgs.nixlore.dev> <183867.patch.3cd154051017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183867#discussion_r933706236
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/openmsx/default.nix b/pkgs/applications/emulators/openmsx/default.nix
> @@ -73,3 +73,4 @@ stdenv.mkDerivation rec {
>      platforms = platforms.unix;
>    };
>  }
> +# TODO: updater script

I'm not sure if this should be here. Guess it doesn't really matter in the grand scheme of things, but not sure.
