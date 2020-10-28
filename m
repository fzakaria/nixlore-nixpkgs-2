From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audiowaveform: init at 1.4.2
Date: Wed, 28 Oct 2020 19:10:28 +0000
Message-ID: <101947.rc513696372@nixpkgs.nixlore.dev>
In-Reply-To: <101947.patch.0823dcedc3d7@nixpkgs.nixlore.dev>
References: <101947@nixpkgs.nixlore.dev> <101947.patch.0823dcedc3d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101947#discussion_r513696372
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/audiowaveform/default.nix b/pkgs/tools/audio/audiowaveform/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    description = "C++ program to generate waveform data and render waveform images from audio files";
> +    longDescription = ''
> +      audiowaveform is a C++ command-line application that generates waveform data from either MP3, WAV, FLAC, or Ogg Vorbis format audio files.
> +      Waveform data can be used to produce a visual rendering of the audio, similar in appearance to audio editing applications.
> +    '';
> +    homepage = "https://github.com/bbc/audiowaveform";
> +    changelog = "https://github.com/bbc/audiowaveform/blob/${version}/ChangeLog";
> +    license = licenses.gpl3;

```suggestion
    license = licenses.gpl3Plus;
```
