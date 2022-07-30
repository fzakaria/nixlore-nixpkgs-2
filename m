From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmsx: 17.0 -> 18.0
Date: Sat, 30 Jul 2022 01:57:40 +0000
Message-ID: <183867.rc933706887@nixpkgs.nixlore.dev>
In-Reply-To: <183867.rc933706236@nixpkgs.nixlore.dev>
References: <183867@nixpkgs.nixlore.dev> <183867.rc933706236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183867#discussion_r933706887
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

I get that part (and would happily review such an addition) -- I'm talking about merging this file with this comment. Like I said though, doesn't really matter, just figured I'd mention it.
