From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soundconverter: init at 4.0.3
Date: Thu, 30 Dec 2021 19:09:34 +0000
Message-ID: <152733.rc776839873@nixpkgs.nixlore.dev>
In-Reply-To: <152733.rc776838668@nixpkgs.nixlore.dev>
References: <152733@nixpkgs.nixlore.dev> <152733.rc776838668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152733#discussion_r776839873
X-GitHub-Login: jakubgs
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

Good to know.
