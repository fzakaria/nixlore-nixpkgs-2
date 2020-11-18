From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: 2.66.2 -> 2.66.3
Date: Wed, 18 Nov 2020 20:03:06 +0000
Message-ID: <104143.r533829252@nixpkgs.nixlore.dev>
In-Reply-To: <104143@nixpkgs.nixlore.dev>
References: <104143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104143#pullrequestreview-533829252
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Changes](https://ftp.gnome.org/pub/GNOME/sources/glib/2.66/glib-2.66.3.news) look okay:

> Overview of changes in GLib 2.66.3
> ==================================
> 
> * Fix awkward bug with `GPollFD` handling in some situations (work by Claudio Saavedra and Eugene M) ([#1592](https://gitlab.gnome.org/GNOME/glib/issues/1592))
> * Fix sending FDs attached to very large D-Bus messages (work by Simon McVittie and Giovanni Campagna) ([#2074](https://gitlab.gnome.org/GNOME/glib/issues/2074))
> * Bugs fixed:
>   - [#1592](https://gitlab.gnome.org/GNOME/glib/issues/1592) Main loop ignores GPollFD sources when there is at least one source ready with priority higher than default one
>   - [!1720](https://gitlab.gnome.org/GNOME/glib/merge_requests/1720) Backport [!1718](https://gitlab.gnome.org/GNOME/glib/merge_requests/1718) “gtrace: Add G_GNUC_PRINTF annotation” to glib-2-66
>   - [!1721](https://gitlab.gnome.org/GNOME/glib/merge_requests/1721) Backport [!1713](https://gitlab.gnome.org/GNOME/glib/merge_requests/1713) “gmain: g_main_context_check() can skip updating polled FD sources” to glib-2-66
>   - [!1723](https://gitlab.gnome.org/GNOME/glib/merge_requests/1723) Backport [!1711](https://gitlab.gnome.org/GNOME/glib/merge_requests/1711) “Fix race in socketclient-slow test” to glib-2-66
>   - [!1727](https://gitlab.gnome.org/GNOME/glib/merge_requests/1727) Backport [!1725](https://gitlab.gnome.org/GNOME/glib/merge_requests/1725) “gdbus: Cope with sending fds in a message that takes multiple writes” to glib-2-66
>   - [!1736](https://gitlab.gnome.org/GNOME/glib/merge_requests/1736) Backport [!1734](https://gitlab.gnome.org/GNOME/glib/merge_requests/1734) “glocalfileinfo: Use a single timeout source at a time for hidden file cache” to glib-2-66
>
