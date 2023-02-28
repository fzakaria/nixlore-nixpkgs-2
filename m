From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mpv: enable swift support
Date: Tue, 28 Feb 2023 03:20:56 +0000
Message-ID: <214944.rc1119535457@nixpkgs.nixlore.dev>
In-Reply-To: <214944.rc1119062424@nixpkgs.nixlore.dev>
References: <214944@nixpkgs.nixlore.dev> <214944.rc1119062424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214944#discussion_r1119535457
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
> @@ -66,7 +66,7 @@
>  , sdl2Support        ? true,           SDL2
>  , sixelSupport       ? false,          libsixel
>  , speexSupport       ? true,           speex
> -, swiftSupport       ? false,          swift
> +, swiftSupport       ? stdenv.isDarwin, swift

Done in https://github.com/NixOS/nixpkgs/commit/8a28ae851dee5306de51352300fceb692bd9c389
