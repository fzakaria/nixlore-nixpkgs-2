From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libadwaita 1.0.1, pangomm 2.50.0
Date: Sun, 02 Jan 2022 23:51:18 +0000
Message-ID: <153235.r842451888@nixpkgs.nixlore.dev>
In-Reply-To: <153235@nixpkgs.nixlore.dev>
References: <153235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153235#pullrequestreview-842451888
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changes look okay:

https://ftp.gnome.org/pub/GNOME/sources/libadwaita/1.0/libadwaita-1.0.1.news

- we do not use tarballs anyway since they were not available when I updated to 1.0.0.

> (https://ftp.gnome.org/pub/GNOME/sources/pangomm/2.49/pangomm-2.49.1.news)
> 2.49.1 (unstable)
>
> * Layout, LayoutIter: Add get_const_line() and get_const_lines()
>   (Kjell Ahlstedt) Issue #10 <https://gitlab.gnome.org/GNOME/pangomm/issues/10> (misos1)
> * GlyphItem: Make most methods public
>   (Kjell Ahlstedt) Issue #11 <https://gitlab.gnome.org/GNOME/pangomm/issues/11> (Josh Bialkowski)

> (https://ftp.gnome.org/pub/GNOME/sources/pangomm/2.50/pangomm-2.50.0.news)
> 2.50.0 (stable):
>
> * AttrList: Add get_attributes(), update(), equal()
>   (Kjell Ahlstedt) Issue #12 <https://gitlab.gnome.org/GNOME/pangomm/issues/12> (misos1)
> * Make CairoFontMap::set_resolution() usable
>   by adding the CairoFontMapImpl class
>   (Kjell Ahlstedt) Issue #15 <https://gitlab.gnome.org/GNOME/pangomm/issues/15> (Ievgenii Meshcheriakov)
> * Add FontMap::get_family()
>   (Kjell Ahlstedt)
> * AttrList: Add to_string() and from_string()
>   Attribute: Add TextTransform, BaselineShift and FontScle enums
>   and some create_attr_*() methods
>   (Kjell Ahlstedt)
>
> Build:
> * Don't include individual pango headers
>   (Matthias Clasen, Kjell Ahlstedt) Merge request !22 <https://gitlab.gnome.org/GNOME/pangomm/merge_requests/22>
> * Support Visual Studio 2022 builds
>   (Chun-wei Fan)
> * Require pango >= 1.49.4
>   (Kjell Ahlstedt)

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
