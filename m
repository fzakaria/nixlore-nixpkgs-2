From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/gnome: document GIO modules
Date: Mon, 14 Jun 2021 17:51:05 +0000
Message-ID: <126591.rc651155401@nixpkgs.nixlore.dev>
In-Reply-To: <126591.patch.653bd18d5192@nixpkgs.nixlore.dev>
References: <126591@nixpkgs.nixlore.dev> <126591.patch.653bd18d5192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126591#discussion_r651155401
X-GitHub-Login: SuperSandro2000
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

```suggestion
The modules are typically installed to `$out/lib/gio/modules/` directory of a package and you need to add them to `GIO_EXTRA_MODULES` if you need any of those features.
```
Maybe add $out. Not sure if that fits with the style of the other parts of the doc.
