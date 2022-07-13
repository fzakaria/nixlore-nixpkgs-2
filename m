From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: 4.4.1 -> 4.4.2
Date: Wed, 13 Jul 2022 13:43:08 +0000
Message-ID: <179507.rc920095467@nixpkgs.nixlore.dev>
In-Reply-To: <179507.rc920014281@nixpkgs.nixlore.dev>
References: <179507@nixpkgs.nixlore.dev> <179507.rc920014281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179507#discussion_r920095467
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -238,8 +238,7 @@ stdenv.mkDerivation rec {
>        a corporation.
>      '';
>      license = licenses.gpl3;
> -    platforms = platforms.all;

Isn't `platforms.all` redundant? Why would platforms by default exclude aarch64-linux?
