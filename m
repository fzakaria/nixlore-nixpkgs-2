From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roon-server: 100700571 -> 100700710
Date: Mon, 01 Feb 2021 19:22:59 +0000
Message-ID: <111523.rc568079704@nixpkgs.nixlore.dev>
In-Reply-To: <111523.rc567702296@nixpkgs.nixlore.dev>
References: <111523@nixpkgs.nixlore.dev> <111523.rc567702296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111523#discussion_r568079704
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/roon-server/default.nix b/pkgs/servers/roon-server/default.nix
> @@ -11,11 +11,15 @@
> [...]
> +  # N.B. The URL is unstable. I've asked for them to provide a stable URL but
> +  # they have ignored me. If this package fails to build for you, you may need
> +  # to update the version and sha256.
> +  # c.f. https://community.roonlabs.com/t/latest-roon-server-is-not-available-for-download-on-nixos/118129
>    src = fetchurl {
> -    url = "http://download.roonlabs.com/updates/stable/RoonServer_linuxx64_${version}.tar.bz2";
> -    sha256 = "191vlzf10ypkk1prp6x2rszlmsihdwpd3wvgf2jg6ckwyxy2hc6k";
> +    url = "https://download.roonlabs.com/builds/RoonServer_linuxx64.tar.bz2";

I don't think so. AFAIK the upstream license doesn't allow for redistribution unfortunately
