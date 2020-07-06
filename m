From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: 2.64.3 -> 2.64.4
Date: Mon, 06 Jul 2020 02:12:22 +0000
Message-ID: <92175.r442738248@nixpkgs.nixlore.dev>
In-Reply-To: <92175@nixpkgs.nixlore.dev>
References: <92175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92175#pullrequestreview-442738248
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

[Changes](https://ftp.gnome.org/pub/GNOME/sources/glib/2.64/glib-2.64.4.news) look okay:

> Overview of changes in GLib 2.64.4
> ==================================
> 
> * Bugs fixed:
> 	 - [#2140](https://gitlab.gnome.org/GNOME/glib/issues/2140) calling malloc in fork child is undefined-behaviour
> 	 - [!1507](https://gitlab.gnome.org/GNOME/glib/merge_requests/1507) Backport [!1504](https://gitlab.gnome.org/GNOME/glib/merge_requests/1504) “win32 gpoll: Fix wait for at least one thread to return” to glib-2-64
> 	 - [!1523](https://gitlab.gnome.org/GNOME/glib/merge_requests/1523) Backport [!1522](https://gitlab.gnome.org/GNOME/glib/merge_requests/1522) “meson: Fix gnulib printf checks” to glib-2-64
> 	 - [!1547](https://gitlab.gnome.org/GNOME/glib/merge_requests/1547) Backport [!1544](https://gitlab.gnome.org/GNOME/glib/merge_requests/1544) “Resolve "calling malloc in fork child is undefined-behaviour"” to glib-2-64
> 
> * Translation updates:
> 	 - Kazakh
> 	 - Slovenian

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
