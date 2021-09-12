From: "mikroskeem" <mikroskeem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quakespasm: add SDL2 support; add Darwin support
Date: Sun, 12 Sep 2021 13:32:09 +0000
Message-ID: <128669.rc706838820@nixpkgs.nixlore.dev>
In-Reply-To: <128669.rc706836741@nixpkgs.nixlore.dev>
References: <128669@nixpkgs.nixlore.dev> <128669.rc706836741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128669#discussion_r706838820
X-GitHub-Login: mikroskeem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/quakespasm/default.nix b/pkgs/games/quakespasm/default.nix
> @@ -1,27 +1,73 @@
> [...]
> +, useSDL2 ? stdenv.isDarwin # TODO: CoreAudio fails to initialize with SDL 1.x for some reason.
> +}:
>  
>  stdenv.mkDerivation rec {
>    pname = "quakespasm";
> -  majorVersion = "0.93";
> -  version = "${majorVersion}.2";
> +  majorVersion = "0.94";

Dropped this variable completely.
