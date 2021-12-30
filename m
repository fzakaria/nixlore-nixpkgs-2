From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soundconverter: init at 4.0.3
Date: Thu, 30 Dec 2021 19:04:48 +0000
Message-ID: <152733.rc776838668@nixpkgs.nixlore.dev>
In-Reply-To: <152733.patch.073e7d59f48f@nixpkgs.nixlore.dev>
References: <152733@nixpkgs.nixlore.dev> <152733.patch.073e7d59f48f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152733#discussion_r776838668
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/soundconverter/default.nix b/pkgs/applications/audio/soundconverter/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    homepage = "https://soundconverter.org/";
> +    description = "Leading audio file converter for the GNOME Desktop";
> +    longDescription = ''
> +      SoundConverter reads anything the GStreamer library can read,
> +      and writes WAV, FLAC, MP3, AAC and Ogg Vorbis files.
> +      Uses Python and GTK+ GUI toolkit, and runs on X Window System.
> +    '';
> +    license = licenses.gpl3;

`gpl3` is unclear, use `gpl3Plus` or `gpl3Only`. See https://discourse.nixos.org/t/lib-licenses-gpl3-co-are-now-deprecated/8206 for more details.
