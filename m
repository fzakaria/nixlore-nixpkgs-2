From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] clutter: add darwin support
Date: Fri, 11 Nov 2022 22:16:40 +0000
Message-ID: <196849.rc1020588897@nixpkgs.nixlore.dev>
In-Reply-To: <196849.rc1009953513@nixpkgs.nixlore.dev>
References: <196849@nixpkgs.nixlore.dev> <196849.rc1009953513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196849#discussion_r1020588897
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cogl/default.nix b/pkgs/development/libraries/cogl/default.nix
> @@ -35,26 +55,47 @@ stdenv.mkDerivation rec {
> [...]
>    # especially not gobject-introspection
> -  propagatedBuildInputs = with xorg; [
> -      glib gdk-pixbuf gobject-introspection wayland mesa
> -      libGL libXrandr libXfixes libXcomposite libXdamage
> -    ]
> -    ++ lib.optionals gstreamerSupport [ gst_all_1.gstreamer
> -                                               gst_all_1.gst-plugins-base ];
> +  propagatedBuildInputs = [

Let’s just keep it as is, unless someone wants to figure that out. cogl and clutter are dead projects, anyway.
