From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] soundux: init at 0.2.7
Date: Thu, 08 Jul 2021 09:33:20 +0000
Message-ID: <129571.rc666030942@nixpkgs.nixlore.dev>
In-Reply-To: <129571.rc665719706@nixpkgs.nixlore.dev>
References: <129571@nixpkgs.nixlore.dev> <129571.rc665719706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129571#discussion_r666030942
X-GitHub-Login: SuperSandro2000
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

> I don't like this, is there any actual standard for this form?

This is the defacto standard and is what would be the standard if we would write it down. Please just follow it.

> or is it your personal preference?

No, it is actually not what I would personally do.
