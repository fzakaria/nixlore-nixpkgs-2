From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] soundux: init at 0.2.7
Date: Thu, 08 Jul 2021 05:01:16 +0000
Message-ID: <129571.rc665870895@nixpkgs.nixlore.dev>
In-Reply-To: <129571.rc665719706@nixpkgs.nixlore.dev>
References: <129571@nixpkgs.nixlore.dev> <129571.rc665719706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129571#discussion_r665870895
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/soundux/default.nix b/pkgs/applications/audio/soundux/default.nix
> @@ -0,0 +1,59 @@
> +{
> +  lib, stdenv, fetchFromGitHub, cmake, ninja, pkg-config, makeWrapper, wrapGAppsHook,
> +  libappindicator-gtk3, openssl, pipewire, pulseaudio, webkitgtk, xorg,
> +  libpulseaudio, libwnck3,
> +  downloaderSupport ? true, ffmpeg, youtube-dl
> +}:

Most code in nixpkgs follow this. nixpkgs-fmt will format the code in the same way.
