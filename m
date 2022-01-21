From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librsvg: 2.52.4 -> 2.52.5
Date: Fri, 21 Jan 2022 12:29:17 +0000
Message-ID: <156043.r859484631@nixpkgs.nixlore.dev>
In-Reply-To: <156043@nixpkgs.nixlore.dev>
References: <156043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156043#pullrequestreview-859484631
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

[Changes](https://ftp.gnome.org/pub/GNOME/sources/librsvg/2.52/librsvg-2.52.5.news) okay:

> Version 2.52.5
> ==============
>
> Just bugfixes this time:
>
> - #812 <https://gitlab.gnome.org/GNOME/librsvg/issues/812> - Fix mangled output in rsvg-convert when redirecting output to
>   a pipe on Windows (Michael Howell).
>
> - #766 <https://gitlab.gnome.org/GNOME/librsvg/issues/766> - When outputting to SVG, rsvg-convert now uses the
>   width/height units specified in the command line; it always used
>   pixels before (Daniel Petri Rocha).
>
> - #814 <https://gitlab.gnome.org/GNOME/librsvg/issues/814> - Fix incorrect top/left margins for SVG/PS/EPS/PDF output
>   (Daniel Petri Rocha).
>
> - #599 <https://gitlab.gnome.org/GNOME/librsvg/issues/599> - Fix incorrect placement of glyphs when text has non-uniform
>   scaling in the X/Y axes.  This is not a librsvg bug, but is fixed by
>   Pango 1.49.3 and later.  Hopefully Pango 1.48.11 will be released
>   soon with this fix as well.  Note that this release of librsvg
>   cannot increase the minimum Pango version to 1.48.11 because it is
>   not released yet.
>
> Miscellaneous:
>
> - Updated crate dependencies: assert_cmd, cast, clap cssparser,
>   float-cmp, itertools, nalgebra, png, proptest, rctree, selectors,
>   system-deps.
>

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
