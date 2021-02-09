From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tizonia-openmax-il: init at 0.22.0
Date: Tue, 09 Feb 2021 00:03:35 +0000
Message-ID: <98217.rc572463918@nixpkgs.nixlore.dev>
In-Reply-To: <98217.patch.19c7fc277d6d@nixpkgs.nixlore.dev>
References: <98217@nixpkgs.nixlore.dev> <98217.patch.19c7fc277d6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98217#discussion_r572463918
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/tizonia-openmax-il/default.nix b/pkgs/applications/audio/tizonia-openmax-il/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  buildInputs = [
> +    SDL bash-completion boost curl.dev dbus.dev faad2 flac.dev lame libev
> +    libfishsound libmad libmediainfo liboggz libopus libpulseaudio.dev
> +    libsndfile libspotify libuuid.dev libvpx libzen log4c mpg123 opusfile
> +    python3 sqlite.dev taglib
> +  ];
> +
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```

stdenv.lib got recently deprecated.
