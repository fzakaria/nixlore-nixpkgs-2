From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gthumb: 3.11.3 -> 3.11.4
Date: Thu, 02 Sep 2021 10:02:08 +0000
Message-ID: <136260.r744865362@nixpkgs.nixlore.dev>
In-Reply-To: <136260@nixpkgs.nixlore.dev>
References: <136260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136260#pullrequestreview-744865362
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Change seems fair, builds and works for me.

- https://gitlab.gnome.org/GNOME/gthumb/-/blob/master/NEWS
- https://gitlab.gnome.org/GNOME/gthumb/-/compare/3.11.3...3.11.4?w=1

> New features and user visible changes:
>
>  * **Added ability to load AVIF/HEIF images using libheif.**
>  * Added ability to save images as AVIF.
>  * Allow to set shortcuts to activate filters.
>  * Added a template editor to edit text values with special codes:
>    script commands, rename templates, print header and footer, etc.
>  * Faster navigation when a directory contains thousands of images.
>  * File list: start more thumbnailers in parallel.
>  * Allow to mount unmounted volumes.
>  * Color picker: added other formats: rgb in % and hsl.
>  * Allow to keep browsing while executing long-running external tools.
>  * Status bar: added button to show the progress dialog.
>  * File properties: do not reset the selection after showing another image.
>  * Histogram: show the properties in a single column to save horizontal space.
>
> Bugs fixed:
>
>  * Install the gThumb import desktop file. (Bruce Schultz)
>  * Contact sheet: fixed themes list always empty.
>  * Thumbnailer: try with the system thumbnailer if the image is null
>    ([!184](https://gitlab.gnome.org/GNOME/gthumb/-/issues/184))
 > * Include locale.h for LC_NUMERIC ([!180](https://gitlab.gnome.org/GNOME/gthumb/-/issues/180))
>  * Raw: Make compatible with LibRaw 0.21 (Chris Mayo)
>  * Folder context menu: do not allow to move if cannot delete.
>  * Folder context menu: do not allow to copy not mounted volumes.
>  * Terminal: enable only for local folders.
>  * File chooser: correctly get the filename extension.

Reviewed-by: bobby285271 <bobby285271@users.noreply.github.com>
