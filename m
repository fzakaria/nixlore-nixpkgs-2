From: "ddelabru" <ddelabru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deadbeefPlugins.musical-spectrum: init at unstable-2020-07-01
Date: Mon, 20 Jun 2022 13:15:08 +0000
Message-ID: <178292.rc901650166@nixpkgs.nixlore.dev>
In-Reply-To: <178292.rc901558444@nixpkgs.nixlore.dev>
References: <178292@nixpkgs.nixlore.dev> <178292.rc901558444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178292#discussion_r901650166
X-GitHub-Login: ddelabru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/deadbeef/plugins/musical-spectrum.nix b/pkgs/applications/audio/deadbeef/plugins/musical-spectrum.nix
> @@ -0,0 +1,38 @@
> [...]
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ deadbeef fftw glib gtk3 ];
> +  makeFlags = [ "gtk3" ];
> +
> +  meta = with lib; {
> +    description = "Musical spectrum plugin for the DeaDBeeF music player";
> +    homepage = "https://github.com/cboxdoerfer/ddb_musical_spectrum";
> +    license = licenses.gpl2;

Changed to `gpl2Plus` based on the license text displayed for this plugin in the DeaDBeeF plugins menu.
