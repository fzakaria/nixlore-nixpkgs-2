From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update liquidsoap to 2.0.5
Date: Mon, 07 Feb 2022 10:41:56 +0000
Message-ID: <140777.rc800525047@nixpkgs.nixlore.dev>
In-Reply-To: <140777.patch.a84778780345@nixpkgs.nixlore.dev>
References: <140777@nixpkgs.nixlore.dev> <140777.patch.a84778780345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140777#discussion_r800525047
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/liquidsoap/full.nix b/pkgs/tools/audio/liquidsoap/full.nix
> @@ -1,73 +1,95 @@
> [...]
> -  buildInputs =
> -    [ which ocamlPackages.ocaml ocamlPackages.findlib
> -      libao portaudio alsa-lib libpulseaudio libjack2
> -      libsamplerate libmad taglib lame libogg
> -      libvorbis speex libtheora libopus zlib
> -      faad2 flac ladspaH ffmpeg frei0r dssi
> -      ocamlPackages.xmlm ocamlPackages.ocaml_pcre
> +  buildInputs =[

```suggestion
  buildInputs = [
```
