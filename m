From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: 2.66.3 -> 2.66.4
Date: Sun, 27 Dec 2020 02:45:24 +0000
Message-ID: <107426.r558900526@nixpkgs.nixlore.dev>
In-Reply-To: <107426@nixpkgs.nixlore.dev>
References: <107426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107426#pullrequestreview-558900526
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

[Changes](https://ftp.gnome.org/pub/GNOME/sources/glib/2.66/glib-2.66.4.news) look okay:

> Overview of changes in GLib 2.66.4
> ==================================
> 
> * Fix some issues in parsing floating point seconds in `GDateTime` ([!1791](https://gitlab.gnome.org/GNOME/glib/merge_requests/1791), [!1797](https://gitlab.gnome.org/GNOME/glib/merge_requests/1797))
> 
> * Fix some issues in handling invalid UTF-8 when parsing for `GDate` ([!1788](https://gitlab.gnome.org/GNOME/glib/merge_requests/1788))
> 
> * Bugs fixed:
>  - [#2264](https://gitlab.gnome.org/GNOME/glib/issues/2264) GPtrArray might call qsort() with NULL data
>  - [!1774](https://gitlab.gnome.org/GNOME/glib/merge_requests/1774) Backport [!1771](https://gitlab.gnome.org/GNOME/glib/merge_requests/1771) “macos: fix frexpl checks in cross-compilation” to glib-2-66
>  - [!1790](https://gitlab.gnome.org/GNOME/glib/merge_requests/1790) Backport [!1788](https://gitlab.gnome.org/GNOME/glib/merge_requests/1788) “gdate: Validate input as UTF-8 before parsing” to glib-2-66
>  - [!1793](https://gitlab.gnome.org/GNOME/glib/merge_requests/1793) Backport [!1791](https://gitlab.gnome.org/GNOME/glib/merge_requests/1791) “gdatetime: Disallow NAN as a number of seconds in a GDateTime” to glib-2-66
>  - [!1799](https://gitlab.gnome.org/GNOME/glib/merge_requests/1799) Backport [!1794](https://gitlab.gnome.org/GNOME/glib/merge_requests/1794) “gio-tool-info: Prevent criticals if mount options are not available” to glib-2-66
>  - [!1805](https://gitlab.gnome.org/GNOME/glib/merge_requests/1805) Backport [!1797](https://gitlab.gnome.org/GNOME/glib/merge_requests/1797) “gdatetime: Improve ISO 8601 parsing to avoid floating point checks” to glib-2-66
> 
>

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
