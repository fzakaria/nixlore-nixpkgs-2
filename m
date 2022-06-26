From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reaper: add support for pipewire-jack
Date: Sun, 26 Jun 2022 11:36:23 +0000
Message-ID: <179179.rc906800302@nixpkgs.nixlore.dev>
In-Reply-To: <179179.patch.134c7be40b47@nixpkgs.nixlore.dev>
References: <179179@nixpkgs.nixlore.dev> <179179.patch.134c7be40b47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179179#discussion_r906800302
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/reaper/default.nix b/pkgs/applications/audio/reaper/default.nix
> @@ -12,6 +12,7 @@
>  , which
>  
>  , jackSupport ? true, libjack2
> +, pipewireJackSupport ? false, pipewire

There doesn't seem to be an equivalent of `config.pulseaudio` for enabling pipewire, but maybe I'm missing something?
