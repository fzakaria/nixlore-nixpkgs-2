From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dino: 0.2.2 -> 0.3.0
Date: Fri, 18 Feb 2022 16:42:50 +0000
Message-ID: <159859.rc810167245@nixpkgs.nixlore.dev>
In-Reply-To: <159859.patch.64c2db945d29@nixpkgs.nixlore.dev>
References: <159859@nixpkgs.nixlore.dev> <159859.patch.64c2db945d29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159859#discussion_r810167245
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/dino/default.nix b/pkgs/applications/networking/instant-messengers/dino/default.nix
> @@ -56,6 +58,13 @@ stdenv.mkDerivation rec {
> [...]
>      librsvg
> +    gspell
> +    srtp
> +    libnice
> +    gnutls
> +    gstreamer
> +    gst-plugins-base
> +    (gst-plugins-good.override { gtkSupport = true; })

This should be moved to all-packages.
