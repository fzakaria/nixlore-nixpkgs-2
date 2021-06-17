From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtkmm: 3.24.4 -> 3.24.5; 4.0.1 -> 4.2.0
Date: Thu, 17 Jun 2021 18:34:05 +0000
Message-ID: <127248.c863470527@nixpkgs.nixlore.dev>
In-Reply-To: <127248@nixpkgs.nixlore.dev>
References: <127248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127248#issuecomment-863470527
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes look okay, thanks.

[3.24.5 (stable)](https://ftp.gnome.org/pub/GNOME/sources/gtkmm/3.24/gtkmm-3.24.5.news):

> Gtk:
> * TreeValueProxy: Mark the copy assignment operator as deleted (Daniel Boles) Issue #94 <https://gitlab.gnome.org/GNOME/gtkmm/issues/94>, merge request !63 <https://gitlab.gnome.org/GNOME/gtkmm/merge_requests/63>
>
> Build:
> * Meson build: Use relative paths to untracked/ (Mingli Yu) Merge request !61 <https://gitlab.gnome.org/GNOME/gtkmm/merge_requests/61>
> * [gdk|gtk]mmconfig.h.*: Don't dllimport on MinGW (Chun-wei Fan) Issue #90 <https://gitlab.gnome.org/GNOME/gtkmm/issues/90> (Lukas K.)
> * Meson build: Make it possible to use gtkmm as a subproject (Kjell Ahlstedt) Merge request !62 <https://gitlab.gnome.org/GNOME/gtkmm/merge_requests/62> (BogDan Vatra)
> * Meson build: No implicit_include_directories (Kjell Ahlstedt)
> * MSVC build: Gtk::TreeModelColumnRecord: Export class selectively (Chun-wei Fan)

[4.0.2 (stable)](https://ftp.gnome.org/pub/GNOME/sources/gtkmm/4.0/gtkmm-4.0.2.news):

> Build:
> * Meson build: Use relative paths to untracked/
>   (Mingli Yu) Merge request !61 <https://gitlab.gnome.org/GNOME/gtkmm/merge_requests/61>
> * [gdk|gtk]mmconfig.h.*: Don't dllimport on MinGW
>   (Chun-wei Fan) Issue #90 <https://gitlab.gnome.org/GNOME/gtkmm/issues/90> (Lukas K.)
> * Meson build: Make it possible to use gtkmm as a subproject
>   (Kjell Ahlstedt) Merge request !62 <https://gitlab.gnome.org/GNOME/gtkmm/merge_requests/62> (BogDan Vatra)
> * Meson build: No implicit_include_directories
>   (Kjell Ahlstedt)
> * MSVC build: Gtk: Export some classes selectively
>   (Chun-wei Fan)

[4.2.0 (stable)](https://ftp.gnome.org/pub/GNOME/sources/gtkmm/4.2/gtkmm-4.2.0.news):

> Gdk:
> * Device: Add get_timestamp().
>   PopupLayout: Add set/get_shadow_width().
>   Surface: Add property_scale_factor().
>   (Kjell Ahlstedt)
>
> Gtk:
> * Stack::get_pages(): Return a Gtk::SelectionListModelImpl
>   (Kjell Ahlstedt) Issue #92 <https://gitlab.gnome.org/GNOME/gtkmm/issues/92> (Wellington Wallace)
> * IconTheme: Add has_gicon().
>   Window: Add set/get/property_handle_menubar_accel().
>   (Kjell Ahlstedt)
> * ShortcutController: Add get_scope(), deprecate the misnamed
>   set_scope() overload.
>   (Kjell Ahlstedt)
>
> Demos:
> * Builder demo: Make the keyboard shortcuts work.
>   (Kjell Ahlstedt)
