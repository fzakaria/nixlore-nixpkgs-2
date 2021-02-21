From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gexiv2: 0.12.1 -> 0.12.2
Date: Sun, 21 Feb 2021 15:43:51 +0000
Message-ID: <113915.r594853627@nixpkgs.nixlore.dev>
In-Reply-To: <113915@nixpkgs.nixlore.dev>
References: <113915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113915#pullrequestreview-594853627
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

[Changes](https://ftp.gnome.org/pub/GNOME/sources/gexiv2/0.12/gexiv2-0.12.2.news) look okay:

> gexiv2 0.12.2 - 20 Feb 2021
>
>  * Introduce gexiv2_metadata_get_exif_data
>  * Clarify License of C/C++ code
>  * Documentation clean-up
>  * Fix filename handling for windows
>  * Fix _get_iptc_tags returning duplicates
>  * Add _get_multiple() for all tag domains
>  * Introduce a set of new functions that will pass on Exiv2's exception
>    instead of silently dropping a warning to the console
>  * Fix XMP tags sort order
>  * Fix xmpText/altLang handling for _get_tag_multiple()
>  * Add XMP namespace lookup
>  * Windows compatibility fixes
>
> Bugs fixed in this release:
>  - https://gitlab.gnome.org/GNOME/gexiv2/issues/10
>  - https://gitlab.gnome.org/GNOME/gexiv2/issues/57
>  - https://gitlab.gnome.org/GNOME/gexiv2/issues/58
>  - https://gitlab.gnome.org/GNOME/gexiv2/issues/59
>  - https://gitlab.gnome.org/GNOME/gexiv2/issues/59
>  - https://gitlab.gnome.org/GNOME/gexiv2/issues/60
>  - https://gitlab.gnome.org/GNOME/gexiv2/issues/61
>  - https://gitlab.gnome.org/GNOME/gexiv2/issues/63
>
> All contributors to this release:
>  - Jens Georg <mail@jensge.org>
>  - postscript-dev <43813-postscript-dev@users.noreply.gitlab.gnome.org>
>  - Jehan <jehan@girinstud.io>
>  - Olav Vitters <olav@vitters.nl>
>

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
