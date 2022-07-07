From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reaper: add support for pipewire-jack
Date: Thu, 07 Jul 2022 00:56:51 +0000
Message-ID: <179179.rc915361311@nixpkgs.nixlore.dev>
In-Reply-To: <179179.rc914360472@nixpkgs.nixlore.dev>
References: <179179@nixpkgs.nixlore.dev> <179179.rc914360472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179179#discussion_r915361311
X-GitHub-Login: AndersonTorres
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

Oh, now I understood. You should substitute all the references of `libjack2` to `jackLibrary` and put `jackLibrary = libjack2;` in all-packages.nix.
