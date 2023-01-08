From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] ffmpeg: merge ffmpeg and ffmpeg-full
Date: Sun, 08 Jan 2023 14:15:37 +0000
Message-ID: <204198.rc1064150327@nixpkgs.nixlore.dev>
In-Reply-To: <204198.rc1063891341@nixpkgs.nixlore.dev>
References: <204198@nixpkgs.nixlore.dev> <204198.rc1063891341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204198#discussion_r1064150327
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -1,205 +1,486 @@
> [...]
> -, Cocoa, CoreMedia, VideoToolbox
> -# Inherit generics
> -, branch, sha256, version, patches ? [], knownVulnerabilities ? []
> -, doCheck ? true
> -, pulseaudioSupport ? stdenv.isLinux
> -, libpulseaudio
> -, ...
> +, strippingDeveloper ? false

( ͡° ͜ʖ ͡°)
