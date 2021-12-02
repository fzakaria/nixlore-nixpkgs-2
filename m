From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pipewire: make valgrind an optional dependency
Date: Thu, 02 Dec 2021 18:27:39 +0000
Message-ID: <147997.rc761361487@nixpkgs.nixlore.dev>
In-Reply-To: <147997.rc761358574@nixpkgs.nixlore.dev>
References: <147997@nixpkgs.nixlore.dev> <147997.rc761358574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147997#discussion_r761361487
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pipewire/default.nix b/pkgs/development/libraries/pipewire/default.nix
> @@ -131,6 +131,9 @@ let
>      ++ lib.optional pulseTunnelSupport libpulseaudio
>      ++ lib.optional zeroconfSupport avahi;
>  
> +    # Optional check dependency.

Fixed.
