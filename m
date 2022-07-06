From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reaper: add support for pipewire-jack
Date: Wed, 06 Jul 2022 03:34:13 +0000
Message-ID: <179179.rc914383490@nixpkgs.nixlore.dev>
In-Reply-To: <179179.rc914360472@nixpkgs.nixlore.dev>
References: <179179@nixpkgs.nixlore.dev> <179179.rc914360472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179179#discussion_r914383490
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/reaper/default.nix b/pkgs/applications/audio/reaper/default.nix
> @@ -11,7 +11,12 @@
>  , xdg-utils
>  , which
>  
> -, jackSupport ? true, libjack2
> +, libjack2

It doesn't work without unfortunately. The `jackLibrary ? libjack2` requires a `libjack2` on its own in the pattern.
Unless you were suggesting something else that I missed?
