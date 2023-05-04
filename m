From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] butt: init at 0.1.37
Date: Thu, 04 May 2023 13:38:56 +0000
Message-ID: <229856.rc1185032065@nixpkgs.nixlore.dev>
In-Reply-To: <229856.patch.4421059915b7@nixpkgs.nixlore.dev>
References: <229856@nixpkgs.nixlore.dev> <229856.patch.4421059915b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229856#discussion_r1185032065
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/butt/default.nix b/pkgs/applications/audio/butt/default.nix
> @@ -0,0 +1,47 @@
> +{ lib, stdenv, fetchurl, pkg-config, fltk13, portaudio, lame, libvorbis, libogg
> +, flac, libopus, libsamplerate, fdk_aac, dbus, openssl, curl }:

One per line.
Almost-asciibetical:

```suggestion
{ lib
, stdenv
, fetchurl
, curl
, dbus
, fdk_aac
, flac
, fltk13
, lame
, libogg
, libopus
, libsamplerate
, libvorbis
, openssl
, pkg-config
, portaudio
}:
```
