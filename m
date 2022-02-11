From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vivaldi: add libpulseaudio as optional dependency
Date: Fri, 11 Feb 2022 08:02:39 +0000
Message-ID: <157940.rc804424011@nixpkgs.nixlore.dev>
In-Reply-To: <157940.patch.99a3b2b5cf83@nixpkgs.nixlore.dev>
References: <157940@nixpkgs.nixlore.dev> <157940.patch.99a3b2b5cf83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157940#discussion_r804424011
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/vivaldi/default.nix b/pkgs/applications/networking/browsers/vivaldi/default.nix
> @@ -12,6 +12,7 @@
>  , proprietaryCodecs ? false, vivaldi-ffmpeg-codecs ? null
>  , enableWidevine ? false, vivaldi-widevine ? null
>  , commandLineArgs ? ""
> +, pulseSupport ? config.pulseaudio or stdenv.linux, libpulseaudio ? null

It is called `stdenv.isLinux`.

EDIT:
You copied my wrong exampe! :D
