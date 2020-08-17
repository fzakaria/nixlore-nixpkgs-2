From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] foot: init at 1.4.4
Date: Mon, 17 Aug 2020 15:30:29 +0000
Message-ID: <95596.rc471559546@nixpkgs.nixlore.dev>
In-Reply-To: <95596.patch.18aeaaeccd80@nixpkgs.nixlore.dev>
References: <95596@nixpkgs.nixlore.dev> <95596.patch.18aeaaeccd80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95596#discussion_r471559546
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/foot/default.nix b/pkgs/applications/misc/foot/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  src = fetchgit {
> +    url = "https://codeberg.org/dnkl/foot.git";
> +    rev = "${version}";
> +    sha256 = "1cr4sz075v18clh8nlvgyxlbvfkhbsg0qrqgnclip5rwa24ry1lg";
> +  };
> +
> +  nativeBuildInputs = [ meson ninja ncurses scdoc tllist wayland-protocols ];
> +  buildInputs = [ fontconfig freetype pixman wayland libxkbcommon fcft pkg-config ];

```suggestion
  buildInputs = [
    fontconfig
    freetype
    pixman
    wayland
    libxkbcommon
    fcft
  ];
```
