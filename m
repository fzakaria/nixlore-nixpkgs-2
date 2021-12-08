From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pango: 1.48.10 -> 1.50.0
Date: Wed, 08 Dec 2021 16:14:03 +0000
Message-ID: <149629.r826640551@nixpkgs.nixlore.dev>
In-Reply-To: <149629@nixpkgs.nixlore.dev>
References: <149629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149629#pullrequestreview-826640551
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changes look good:

> (https://ftp.gnome.org/pub/GNOME/sources/pango/1.49/pango-1.49.0.news)
> Overview of changes in 1.49.0
> =============================
> * Rename git `master` branch to `main` (#579 <https://gitlab.gnome.org/GNOME/pango/issues/579>)
> * Bump version to 1.49
>
> (https://ftp.gnome.org/pub/GNOME/sources/pango/1.49/pango-1.49.1.news)
> Overview of changes in 1.49.1
> =============================
> * Only recompute log attrs when needed
> * Validate log attrs
> * Fix conformance issues in Thai and Indic linebreaking
> * Add pango_attr_break to support customizing line and word breaks
> * Add font-dependent baseline shifts and sizing for super- and subscripts
> * Improve hyphenation support
> * pango-view: Visualize caret positions and slopes
> * pango-view: Show glyph rects
> * pango-view: Make --annotate easier to use
> * Add pango_layout_get_caret_pos to support sloped carets
> * Improve caret positioning for ligatures
> * Better under- and overline placement
> * layout: Allocate a bit less
> * layout: Fix cluster extents with rise
> * Add pango_layout_iter_get_run_baseline
> * Add pango_glyph_string_index_to_x_full
> * coretext: Set size on font descriptions
> * Add color information to PangoGlyphVisAttr
>
>
> (https://ftp.gnome.org/pub/GNOME/sources/pango/1.49/pango-1.49.2.news)
> Overview of changes in 1.49.2
> =============================
> * Update Unicode data to Unicode 14
> * Fix underlining of spaces
> * Round font metrics when appropriate
> * Fix some corner cases of cursor positioning
> * Handle Catalan middle-dot in text segmentation
>
>
> (https://ftp.gnome.org/pub/GNOME/sources/pango/1.49/pango-1.49.3.news)
> Overview of changes in 1.49.3
> =============================
> * Fix hinting of glyph metrics
> * Fix logical glyph extents in vertical gravities
> * Visualize more default-ignorable glyphs
> * Fix advance widths in transformed contexts
> * Implement Small Caps and other casing variations
>
>
> (https://ftp.gnome.org/pub/GNOME/sources/pango/1.49/pango-1.49.4.news)
> Overview of changes in 1.49.4, 27-11-2021
> =========================================
> * Require fontconfig 2.13
> * Require harfbuzz 2.6
> * Many fixes to line breaking accuracy
> * coretext: Correctly clamp text weights at min/max values
> * Add serialization api for PangoLayout, PangoFont and PangoAttrList
> * Require json-glib
> * tests: Use serialized layouts for test cases
> * tests: Include fonts in git
> * pango-view: Accept serialized layouts
> * Fix a rounding problem with font metrics
> * Fix visible space display using ␣
>
>
> (https://ftp.gnome.org/pub/GNOME/sources/pango/1.50/pango-1.50.0.news)
> Overview of changes in 1.50.0, 02-12-2021
> =========================================
> * Fix glyph placement in gravity east
> * Fix line heights in improper gravities
> * Only shown selected ignorables with nicks
> * Support tab alignments other than left
> * Support custom decimal points on decimal tabs
> * Fix a pango-view crash
> * Optimize handling of many tabs
> * Drop json-glib dependency

json-glib was only a temporary dependency (they are now rolling their own JSON parser).

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
