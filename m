From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tizonia-openmax-il: init at 0.22.0
Date: Tue, 09 Feb 2021 00:04:24 +0000
Message-ID: <98217.rc572464221@nixpkgs.nixlore.dev>
In-Reply-To: <98217.patch.19c7fc277d6d@nixpkgs.nixlore.dev>
References: <98217@nixpkgs.nixlore.dev> <98217.patch.19c7fc277d6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98217#discussion_r572464221
X-GitHub-Login: SuperSandro2000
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

lgpl3Plus or lgpl3Only?
