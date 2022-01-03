From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Citra: Refactor & Update
Date: Mon, 03 Jan 2022 20:06:49 +0000
Message-ID: <152936.rc777680033@nixpkgs.nixlore.dev>
In-Reply-To: <152936.rc777569697@nixpkgs.nixlore.dev>
References: <152936@nixpkgs.nixlore.dev> <152936.rc777569697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152936#discussion_r777680033
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/citra/base.nix b/pkgs/misc/emulators/citra/base.nix
> @@ -0,0 +1,215 @@
> [...]
> +, pulseSupport     ? config.pulseaudio or stdenv.isLinux, libpulseaudio ? null
> +, sndioSupport     ? true,                                sndio         ? null
> +, udevSupport      ? stdenv.isLinux,                      udev          ? null
> +}:
> +
> +with lib;
> +let
> +  cpp-jwt-src = fetchFromGitHub {

Indeed, would you be willing to work on such a script? You seem to have experience in that area. I'd also like to spin some of these off into their own derivations when it makes sense.
