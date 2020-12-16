From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk3: 3.24.23 -> 3.24.24
Date: Wed, 16 Dec 2020 16:00:43 +0000
Message-ID: <107037.r553835252@nixpkgs.nixlore.dev>
In-Reply-To: <107037@nixpkgs.nixlore.dev>
References: <107037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107037#pullrequestreview-553835252
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

[Changes](https://ftp.gnome.org/pub/GNOME/sources/gtk+/3.24/gtk+-3.24.24.news) look okay:

> Overview of Changes in GTK+ 3.24.24
> ===================================
> 
> * GtkColorChooser:
>   - Update the default color palette
> * GtkFontChooser:
>   - Fix family-only mode to return regular style
> * GtkTreeView:
>   - Don't set focus-on-click for header buttons
> * Accessibility:
>   - Implement scrollSubstringTo
>   - Add a11y support to GtkPlug/GtkSocket
> * Printing:
>   - Allow the lpr backend to print pdf and ps files
> * Theme:
>   - Update gesture graphics
>   - Update HighContrast css
> * Wayland:
>   - Support the primary-selection-unstable-v1 protocol
> * X11:
>   - Fix a crash with parent-relative backgrounds
> * Broadway:
>   - Set modifier state of scroll events
> * Build:
>   - Fix pc file generation on NixOS
> * OS X:
>   - Restore command-key bindings
> * Windows:
>   - Fix meson build with epoxy subproject
> * Translation updates

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
