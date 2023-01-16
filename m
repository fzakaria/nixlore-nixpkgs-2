From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-epub-thumbnailer: init at 1.7
Date: Mon, 16 Jan 2023 20:22:34 +0000
Message-ID: <211138.rc1071560097@nixpkgs.nixlore.dev>
In-Reply-To: <211138.rc1071553173@nixpkgs.nixlore.dev>
References: <211138@nixpkgs.nixlore.dev> <211138.rc1071553173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211138#discussion_r1071560097
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/misc/gnome-epub-thumbnailer/default.nix b/pkgs/desktops/gnome/misc/gnome-epub-thumbnailer/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  nativeBuildInputs = [
> +    libxml2
> +    meson
> +    ninja
> +    pkg-config
> +  ];
> +
> +  buildInputs = [

SVG generation work correctly without this dependency, unsure where it pulls it in.
