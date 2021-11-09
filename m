From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Package the (Pop!_OS) COSMIC Desktop Environment
Date: Tue, 09 Nov 2021 22:28:26 +0000
Message-ID: <144411.rc746095836@nixpkgs.nixlore.dev>
In-Reply-To: <144411.patch.fe87d6180292@nixpkgs.nixlore.dev>
References: <144411@nixpkgs.nixlore.dev> <144411.patch.fe87d6180292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144411#discussion_r746095836
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/core/pop-desktop-widget/default.nix b/pkgs/desktops/gnome/core/pop-desktop-widget/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    name = "${pname}-${version}";
> +    hash = "sha256-/Sa/eImZZ+XeeCJueZOEhAmz0MA9yjW58jbFmXk4HL0=";
> +  };
> +
> +  nativeBuildInputs = [ pkg-config glib rustPlatform.cargoSetupHook rustPlatform.rust.cargo ];
> +  buildInputs = [ gst_all_1.gstreamer gtk3 libhandy ];
> +
> +  installFlags = [ "prefix=" "DESTDIR=$(out)" ];

https://github.com/NixOS/nixpkgs/issues/65718
