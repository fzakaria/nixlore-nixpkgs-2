From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librsvg: 2.52.3 -> 2.52.4
Date: Thu, 09 Dec 2021 19:14:49 +0000
Message-ID: <149906.r828095142@nixpkgs.nixlore.dev>
In-Reply-To: <149906@nixpkgs.nixlore.dev>
References: <149906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149906#pullrequestreview-828095142
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

[Changes](https://ftp.gnome.org/pub/GNOME/sources/librsvg/2.52/librsvg-2.52.4.news) look okay:

> Version 2.52.4
> ==============
>
> New features:
>
> - #816 <https://gitlab.gnome.org/GNOME/librsvg/issues/816> - Support the isolation property from the Compositing and
>   Blending Level 1 specification.
>
> - Support Visual Studio 2022 (Chun-wei Fan).
>
> Fixes:
>
> - #818 <https://gitlab.gnome.org/GNOME/librsvg/issues/818> - The opacity and mix-blend-mode properties were not being
>   applied when an element has a mask.
>
> - Fix panic when an empty group has a pattern fill and filters.
>
> - Fix the tests on Windows; the still only work when Fontconfig is
>   present (Chun-wei Fan).
>
> - Work around a bug in the cairo-rs bindings in the test suite, that
>   only manifests itself in s/390x due to its calling convention.  See
>   https://github.com/gtk-rs/gtk-rs-core/issues/335
>
>

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
