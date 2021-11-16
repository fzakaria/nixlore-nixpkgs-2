From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] {id3lib,game-music-emu,mpd,a52dec,yabai,handbrake,cmus}: fix on aarch64-darwin
Date: Tue, 16 Nov 2021 18:01:13 +0000
Message-ID: <137942.rc750532205@nixpkgs.nixlore.dev>
In-Reply-To: <137942.patch.c9a649da9657@nixpkgs.nixlore.dev>
References: <137942@nixpkgs.nixlore.dev> <137942.patch.c9a649da9657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137942#discussion_r750532205
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/liba52/default.nix b/pkgs/development/libraries/liba52/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  nativeBuildInputs = [ autoreconfHook ];
> +
> +  meta = with lib; {
> +    description = "ATSC A/52 stream decoder";
> +    homepage = "https://code.videolan.org/videolan/liba52";
> +    platforms = platforms.unix;
> +    license = licenses.gpl2Plus;

Missing maintainer
