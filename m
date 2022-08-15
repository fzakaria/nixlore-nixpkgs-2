From: "sagehane" <sagehane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raylib: Add `waylandSupport` option
Date: Mon, 15 Aug 2022 08:27:31 +0000
Message-ID: <180287.rc945520868@nixpkgs.nixlore.dev>
In-Reply-To: <180287.rc945482851@nixpkgs.nixlore.dev>
References: <180287@nixpkgs.nixlore.dev> <180287.rc945482851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180287#discussion_r945520868
X-GitHub-Login: sagehane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/raylib/default.nix b/pkgs/development/libraries/raylib/default.nix
> @@ -4,9 +4,15 @@
>    alsaSupport ? stdenv.hostPlatform.isLinux, alsa-lib,
>    pulseSupport ? stdenv.hostPlatform.isLinux, libpulseaudio,
>    sharedLib ? true,
> -  includeEverything ? true
> +  includeEverything ? true,
> +  waylandSupport

Totally forgot. I'll change it to `waylandSupport ? false` to match glfw's expression.
