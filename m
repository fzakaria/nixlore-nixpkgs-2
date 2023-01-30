From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotify-player: init at 0.10.0
Date: Mon, 30 Jan 2023 15:55:52 +0000
Message-ID: <213596.rc1090817492@nixpkgs.nixlore.dev>
In-Reply-To: <213596.patch.ffc15c70603c@nixpkgs.nixlore.dev>
References: <213596@nixpkgs.nixlore.dev> <213596.patch.ffc15c70603c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213596#discussion_r1090817492
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/spotify-player/default.nix b/pkgs/applications/audio/spotify-player/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  cargoSha256 = "sha256-QeQ3PYI5RmbJ+VQ9hLSTXgQXVVoID5zbRqSTrbWzVy8=";
> +
> +  nativeBuildInputs = [ pkg-config cmake ];
> +  buildInputs = [ openssl alsa-lib dbus fontconfig ];
> +
> +  buildNoDefaultFeatures = true;
> +  buildFeatures = [ "rodio-backend" "media-control" "image" "lyric-finder" ];

Could you maybe make the lists one item per line? It will make diffs nicer to read and `git blame` easier to use.
