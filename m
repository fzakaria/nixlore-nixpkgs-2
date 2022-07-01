From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: 2.72.2 -> 2.72.3
Date: Fri, 01 Jul 2022 13:08:03 +0000
Message-ID: <179766.r1026197146@nixpkgs.nixlore.dev>
In-Reply-To: <179766@nixpkgs.nixlore.dev>
References: <179766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179766#pullrequestreview-1026197146
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

[Changes](https://ftp.gnome.org/pub/GNOME/sources/glib/2.72/glib-2.72.3.news) look okay:

> Overview of changes in GLib 2.72.3
> ==================================
>
> * Bugs fixed:
>   - #1941 <https://gitlab.gnome.org/GNOME/glib/issues/1941> disposing a non-cancelled inotify GFileMonitor causes deadlocks
>   - #2597 <https://gitlab.gnome.org/GNOME/glib/issues/2597> Crash in g_socket_client_enumerator_callback when proxy resolving
>   - #2639 <https://gitlab.gnome.org/GNOME/glib/issues/2639> xdgmime update breaks webkit2gtk file:// requests
>   - #2670 <https://gitlab.gnome.org/GNOME/glib/issues/2670> Growing memory when using cancellable in g_socket_client_connect_async
>   - !2703 <https://gitlab.gnome.org/GNOME/glib/merge_requests/2703> glocalfilemonitor: Avoid file monitor destruction from event thread
>   - !2709 <https://gitlab.gnome.org/GNOME/glib/merge_requests/2709> Backport !2707 <https://gitlab.gnome.org/GNOME/glib/merge_requests/2707> “credentials: macos: check for existence of LOCAL_PEERPID” to glib-2-72
>   - !2720 <https://gitlab.gnome.org/GNOME/glib/merge_requests/2720> Backport !2708 <https://gitlab.gnome.org/GNOME/glib/merge_requests/2708> “xdgmime: Fix broken file:// content type lookups for webkitgtk” to glib-2-72
>   - !2750 <https://gitlab.gnome.org/GNOME/glib/merge_requests/2750> Backport !2745 <https://gitlab.gnome.org/GNOME/glib/merge_requests/2745> “gsocketclient: Fix still-reachable references to cancellables” to glib-2-72
>   - !2787 <https://gitlab.gnome.org/GNOME/glib/merge_requests/2787> Backport !2742 <https://gitlab.gnome.org/GNOME/glib/merge_requests/2742> “proxyaddressenumerator: set error parameter more thoughtfully” to glib-2-72

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
