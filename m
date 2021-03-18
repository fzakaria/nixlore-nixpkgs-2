From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: 2.66.4 -> 2.66.8
Date: Thu, 18 Mar 2021 22:25:28 +0000
Message-ID: <115436.c802349398@nixpkgs.nixlore.dev>
In-Reply-To: <115436@nixpkgs.nixlore.dev>
References: <115436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115436#issuecomment-802349398
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds good.

(https://ftp.gnome.org/pub/GNOME/sources/glib/2.66/glib-2.66.8.news)
Overview of changes in GLib 2.66.8
==================================

* Fix a security issue when using `g_file_replace()` with
  `G_FILE_CREATE_REPLACE_DESTINATION` (#2325 <https://gitlab.gnome.org/GNOME/glib/issues/2325>)

* Bugs fixed:
 - #2325 <https://gitlab.gnome.org/GNOME/glib/issues/2325> file-roller symlink attack
 - !1982 <https://gitlab.gnome.org/GNOME/glib/merge_requests/1982> Backport !2325 <https://gitlab.gnome.org/GNOME/glib/merge_requests/2325> “file-roller symlink attack” to glib-2-66
 - !1990 <https://gitlab.gnome.org/GNOME/glib/merge_requests/1990> Backport !1976 <https://gitlab.gnome.org/GNOME/glib/merge_requests/1976> “Use the right permissions for directory watching on Win32” to glib-2-66
