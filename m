From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: 0.32.0 -> 0.33.0
Date: Tue, 24 Nov 2020 13:48:52 +0000
Message-ID: <104716.rc529557749@nixpkgs.nixlore.dev>
In-Reply-To: <104716.patch.d1487097ef21@nixpkgs.nixlore.dev>
References: <104716@nixpkgs.nixlore.dev> <104716.patch.d1487097ef21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104716#discussion_r529557749
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
> @@ -39,13 +39,8 @@
> [...]
>  , rubberbandSupport  ? stdenv.isLinux, rubberband    ? null
> -# NOTE: samba support should be removed on the next mpv release, see also:
> -# https://github.com/NixOS/nixpkgs/pull/89145#issuecomment-636424362
> -# Please remove this line on the next mpv release.
> -, sambaSupport       ? false,          samba         ? null
>  , screenSaverSupport ? true,           libXScrnSaver ? null
>  , sdl2Support        ? true,           SDL2          ? null
> -, sndioSupport       ? true,           sndio         ? null

Was this removed upstream?
