From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ffmpeg: include svt-av1 in small variant
Date: Sat, 15 Jul 2023 09:23:30 +0000
Message-ID: <243551.rc1264366431@nixpkgs.nixlore.dev>
In-Reply-To: <243551.patch.9836e250547d@nixpkgs.nixlore.dev>
References: <243551@nixpkgs.nixlore.dev> <243551.patch.9836e250547d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243551#discussion_r1264366431
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -33,7 +33,6 @@
>  , withBzlib ? withHeadlessDeps
>  , withCaca ? withFullDeps # Textual display (ASCII art)
>  , withCelt ? withFullDeps # CELT decoder
> -, withCrystalhd ? withFullDeps

Nit: Separate commit. Makes a potential revert easier.
