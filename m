From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: 2.68.2 -> 2.68.3
Date: Thu, 17 Jun 2021 14:17:19 +0000
Message-ID: <127213.r686370105@nixpkgs.nixlore.dev>
In-Reply-To: <127213@nixpkgs.nixlore.dev>
References: <127213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127213#pullrequestreview-686370105
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

[Changes](https://ftp.gnome.org/pub/GNOME/sources/glib/2.68/glib-2.68.3.news) look okay:

> Overview of changes in GLib 2.68.3
> ==================================
>
> * Bugs fixed:
> 	   - #2311 <https://gitlab.gnome.org/GNOME/glib/issues/2311> testfilemonitor test leaks ip_watched_file_t struct
> 	   - #2417 <https://gitlab.gnome.org/GNOME/glib/issues/2417> GFile: `g_file_replace_contents()` reports `G_IO_ERROR_WRONG_ETAG` when saving from a symlink
> 	   - !2133 <https://gitlab.gnome.org/GNOME/glib/merge_requests/2133> Backport !2128 <https://gitlab.gnome.org/GNOME/glib/merge_requests/2128> “inotify: Fix a memory leak” to glib-2-68
> 	   - !2137 <https://gitlab.gnome.org/GNOME/glib/merge_requests/2137> Backport !2136 <https://gitlab.gnome.org/GNOME/glib/merge_requests/2136> “tlscertificate: Avoid possible invalid read” to glib-2-68
> 	   - !2141 <https://gitlab.gnome.org/GNOME/glib/merge_requests/2141> Backport !2138 <https://gitlab.gnome.org/GNOME/glib/merge_requests/2138> “glocalfileoutputstream: Fix ETag check when replacing through a symlink” to glib-2-68
>

Thanks.

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
