From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kotatogram-desktop: 1.4.1 -> 1.4.9 and add Darwin support
Date: Tue, 15 Feb 2022 22:54:45 +0000
Message-ID: <148672.rc807386402@nixpkgs.nixlore.dev>
In-Reply-To: <148672.patch.1a8e99e7f84d@nixpkgs.nixlore.dev>
References: <148672@nixpkgs.nixlore.dev> <148672.patch.1a8e99e7f84d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148672#discussion_r807386402
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix
> @@ -1,53 +1,110 @@
> [...]
> +, openalSoft, minizip, libopus, alsa-lib, libpulseaudio, range-v3
> +, tl-expected, hunspell, glibmm, webkitgtk, jemalloc, rnnoise
> +, abseil-cpp, microsoft_gsl, wayland, libicns, Cocoa, CoreFoundation
> +, CoreServices, CoreText, CoreGraphics, CoreMedia, OpenGL, AudioUnit
> +, ApplicationServices, Foundation, AGL, Security, SystemConfiguration
> +, Carbon, AudioToolbox, VideoToolbox, VideoDecodeAcceleration
> +, AVFoundation, CoreAudio, CoreVideo, CoreMediaIO, QuartzCore, AppKit
> +, CoreWLAN, WebKit, IOKit, GSS, MediaPlayer, IOSurface, Metal, MetalKit

I would recommend to not reflow this but format it with `nixpkgs-fmt`. Then the diffs will also be shorter and nicer.
