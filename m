From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add fuzzel
Date: Mon, 06 Jul 2020 03:55:17 +0000
Message-ID: <92390.rc449971297@nixpkgs.nixlore.dev>
In-Reply-To: <92390.patch.d70ea548404b@nixpkgs.nixlore.dev>
References: <92390@nixpkgs.nixlore.dev> <92390.patch.d70ea548404b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92390#discussion_r449971297
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fcft/default.nix b/pkgs/development/libraries/fcft/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +  nativeBuildInputs = [ pkgconfig meson ninja ];
> +  buildInputs = [ freetype fontconfig pixman ];
> +
> +  meta = with lib; {
> +    homepage = "https://codeberg.org/dnkl/fcft";
> +    description = "A simple library for font loading and glyph rasterization using FontConfig, FreeType and pixman.";
> +    maintainers = with maintainers; [ fionera ];

Looks like MIT license: https://codeberg.org/dnkl/fcft/src/branch/master/meson.build#L3
