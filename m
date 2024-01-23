From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hybrid-bar: init at 0.4.9
Date: Tue, 23 Jan 2024 14:39:42 +0000
Message-ID: <200208.rc1463381832@nixpkgs.nixlore.dev>
In-Reply-To: <200208.patch.1c57dc503684@nixpkgs.nixlore.dev>
References: <200208@nixpkgs.nixlore.dev> <200208.patch.1c57dc503684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200208#discussion_r1463381832
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hybrid-bar/package.nix b/pkgs/by-name/hy/hybrid-bar/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    gtk-layer-shell
> +    atk
> +    gdk-pixbuf
> +    glib
> +    gtk3
> +    pango
> +  ];
> +

```suggestion

  doCheck = !stdenv.isAarch64;

```
