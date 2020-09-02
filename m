From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-network-displays: init at 0.90.4
Date: Wed, 02 Sep 2020 08:08:37 +0000
Message-ID: <96951.rc481865227@nixpkgs.nixlore.dev>
In-Reply-To: <96951@nixpkgs.nixlore.dev>
References: <96951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96951#discussion_r481865227
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/apps/gnome-network-displays/default.nix b/pkgs/desktops/gnome-3/apps/gnome-network-displays/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +    gst_all_1.gst-rtsp-server
> +    networkmanager
> +    libpulseaudio
> +  ];
> +
> +  # It needs this but it doesn't search for it during meson's config and without
> +  # this the build fails
> +  NIX_CFLAGS_COMPILE = "-I${glib.dev}/include/gio-unix-2.0";

https://github.com/NixOS/nixpkgs/issues/36468
