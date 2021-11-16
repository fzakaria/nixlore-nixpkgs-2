From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snis: init at 20211017
Date: Tue, 16 Nov 2021 15:18:31 +0000
Message-ID: <142034.rc750379698@nixpkgs.nixlore.dev>
In-Reply-To: <142034.patch.2c3ee2223917@nixpkgs.nixlore.dev>
References: <142034@nixpkgs.nixlore.dev> <142034.patch.2c3ee2223917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142034#discussion_r750379698
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/snis/default.nix b/pkgs/games/snis/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +                                             --replace "espeak" "${espeak-classic}/bin/espeak" \
> +                                             --replace "play" "${sox}/bin/play" \
> +                                             --replace "aplay" "${alsa-utils}/bin/aplay" \
> +                                             --replace "/bin/rm" "${coreutils}/bin/rm"
> +  '';
> +
> +  nativeBuildInputs = [ pkg-config openscad ];
> +  buildInputs = [ coreutils portaudio libbsd libpng libvorbis SDL2 lua5_2 glew openssl picotts sox alsa-utils libopus.dev ];

```suggestion
  buildInputs = [ coreutils portaudio libbsd libpng libvorbis SDL2 lua5_2 glew openssl picotts sox alsa-utils libopus ];
```
