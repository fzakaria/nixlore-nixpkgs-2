From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webp-pixbuf-loader: init at 0.0.3
Date: Mon, 03 Oct 2022 19:06:08 +0000
Message-ID: <152312.rc986129454@nixpkgs.nixlore.dev>
In-Reply-To: <152312.patch.6f0689ddca3b@nixpkgs.nixlore.dev>
References: <152312@nixpkgs.nixlore.dev> <152312.patch.6f0689ddca3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152312#discussion_r986129454
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/webp-pixbuf-loader/default.nix b/pkgs/development/libraries/webp-pixbuf-loader/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "WebP GDK Pixbuf Loader library";
> +    homepage = "https://github.com/aruiz/webp-pixbuf-loader";
> +    license = licenses.lgpl2Plus;
> +    platforms = platforms.unix;
> +    maintainers = [ maintainers.cwyc ];

```suggestion
    maintainers = [ maintainers.cwyc ];
    # meson.build:16:0: ERROR: Program or command 'gcc' not found or not executable
    broken = stdenv.isDarwin;
```
