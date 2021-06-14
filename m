From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/gnome: document GIO modules
Date: Mon, 14 Jun 2021 20:15:22 +0000
Message-ID: <126591.rc651246635@nixpkgs.nixlore.dev>
In-Reply-To: <126591.rc651155401@nixpkgs.nixlore.dev>
References: <126591@nixpkgs.nixlore.dev> <126591.rc651155401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126591#discussion_r651246635
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/gnome.section.md b/doc/languages-frameworks/gnome.section.md
> @@ -8,12 +8,30 @@ Programs in the GNOME universe are written in various languages but they all use
> [...]
> +GLib’s [GIO](https://developer.gnome.org/gio/stable/ch01.html) library supports several [extension points](https://developer.gnome.org/gio/stable/extending-gio.html). Notably, they allow:
> +
> +* implementing settings backends (already [mentioned](#ssec-gnome-settings))
> +* adding TLS support
> +* proxy settings
> +* virtual file systems
> +
> +The modules are typically installed to `lib/gio/modules/` directory of a package and you need to add them to `GIO_EXTRA_MODULES` if you need any of those features.

I tend to omit the outputs since it is already complicated enough and it would have to be `${!outputLib}`.
