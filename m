From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: 2.70.2 -> 2.70.3
Date: Fri, 11 Feb 2022 08:13:54 +0000
Message-ID: <158891.c1035966533@nixpkgs.nixlore.dev>
In-Reply-To: <158891@nixpkgs.nixlore.dev>
References: <158891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158891#issuecomment-1035966533
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Changes](https://ftp.gnome.org/pub/GNOME/sources/glib/2.70/glib-2.70.3.news) look okay:

> Overview of changes in GLib 2.70.3
> ==================================
>
> * Several important fixes to FD handling in gspawn (#2503 <https://gitlab.gnome.org/GNOME/glib/issues/2503>, #2506 <https://gitlab.gnome.org/GNOME/glib/issues/2506>, #2580 <https://gitlab.gnome.org/GNOME/glib/issues/2580>)
>
> * Several important fixes to GDBus message and GVariant parsing of invalid data (#2557 <https://gitlab.gnome.org/GNOME/glib/issues/2557>, #2572 <https://gitlab.gnome.org/GNOME/glib/issues/2572>)
>
> * Fix potential data loss due to missing fsync when saving files on btrfs (!2437 <https://gitlab.gnome.org/GNOME/glib/merge_requests/2437>)
>
> * Bugs fixed:
>    - #2503 <https://gitlab.gnome.org/GNOME/glib/issues/2503> gspawn.c may clobber target fds
>    - #2506 <https://gitlab.gnome.org/GNOME/glib/issues/2506> gspawn.c fails to close child_err_report_fd if it is duped to avoid conflation with one of the target_fds
>    - #2557 <https://gitlab.gnome.org/GNOME/glib/issues/2557> Arrays of zero-element tuples with non-zero length lead to infinite loops in g_dbus_message_new_from_blob
>    - #2572 <https://gitlab.gnome.org/GNOME/glib/issues/2572> Check for GVariant recursion depth before recursing
>    - #2580 <https://gitlab.gnome.org/GNOME/glib/issues/2580> gspawn doesn't set CLOEXEC if close_range fails unexpectedly
>    - !2394 <https://gitlab.gnome.org/GNOME/glib/merge_requests/2394> Backport !1968 <https://gitlab.gnome.org/GNOME/glib/merge_requests/1968> “gspawn: Fix file descriptor conflation issues” to glib-2-70
>    - !2415 <https://gitlab.gnome.org/GNOME/glib/merge_requests/2415> Backport !2412 <https://gitlab.gnome.org/GNOME/glib/merge_requests/2412> “paramspec: fix unref annotation” to glib-2-70
>    - !2437 <https://gitlab.gnome.org/GNOME/glib/merge_requests/2437> Backport !2425 <https://gitlab.gnome.org/GNOME/glib/merge_requests/2425> “gfileutils: Remove outdated BTRFS fsync optimization from set_contents” to glib-2-70
>    - !2444 <https://gitlab.gnome.org/GNOME/glib/merge_requests/2444> Backport !2435 <https://gitlab.gnome.org/GNOME/glib/merge_requests/2435> “gspawn: Report errors with closing file descriptors between fork/exec” to glib-2-70
>    - !2455 <https://gitlab.gnome.org/GNOME/glib/merge_requests/2455> Backport !2454 <https://gitlab.gnome.org/GNOME/glib/merge_requests/2454> gdbusmessage and gvariant fixes to glib-2-70
>
> * Translation updates
