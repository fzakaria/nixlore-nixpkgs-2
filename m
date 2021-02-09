From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tizonia-openmax-il: init at 0.22.0
Date: Tue, 09 Feb 2021 09:51:38 +0000
Message-ID: <98217.rc572740178@nixpkgs.nixlore.dev>
In-Reply-To: <98217.rc572464221@nixpkgs.nixlore.dev>
References: <98217@nixpkgs.nixlore.dev> <98217.rc572464221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98217#discussion_r572740178
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/tizonia-openmax-il/default.nix b/pkgs/applications/audio/tizonia-openmax-il/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    description = "Command-line streaming music client/server for Linux";
> +    longDescription = ''
> +      Includes support for Spotify (Premium), Google Play Music (free and paid
> +      tiers), YouTube, SoundCloud, TuneIn and iHeart Internet Radio
> +      directories, Plex servers and Chromecast devices.
> +    '';
> +    homepage = "https://tizonia.org/";
> +    license = licenses.lgpl3;

I don't see the "or later" clause in this: https://docs.tizonia.org/overview/COPYING.LESSER.html
