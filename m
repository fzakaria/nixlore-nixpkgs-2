From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: 4.4.1 -> 4.4.2
Date: Wed, 06 Jul 2022 16:02:27 +0000
Message-ID: <179507.rc915014880@nixpkgs.nixlore.dev>
In-Reply-To: <179507.patch.fea398ab65e5@nixpkgs.nixlore.dev>
References: <179507@nixpkgs.nixlore.dev> <179507.patch.fea398ab65e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179507#discussion_r915014880
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -239,7 +239,7 @@ stdenv.mkDerivation rec {
>      '';
>      license = licenses.gpl3;
>      platforms = platforms.all;

Redundant.
