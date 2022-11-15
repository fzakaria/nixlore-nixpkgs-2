From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headlines: init at 0.7.2
Date: Tue, 15 Nov 2022 17:02:28 +0000
Message-ID: <197501.c1315610123@nixpkgs.nixlore.dev>
In-Reply-To: <197501@nixpkgs.nixlore.dev>
References: <197501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197501#issuecomment-1315610123
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latest version always crashes for me after loading the gui.
```
** (process:1648300): WARNING **: 18:01:03.441: Can't set the global locale to the user's preferred locale.
   locale::facet::_S_create_c_locale name not valid
   The environment variable LANG may be wrong.


(process:1648300): Gtk-WARNING **: 18:01:03.443: Locale not supported by C library.
	Using the fallback 'C' locale.

(headlines:1648300): Gtk-WARNING **: 18:01:03.583: Allocating size to AdwViewSwitcherBar 0x17b62f0 without calling gtk_widget_measure(). How does the code know the size to allocate?

(headlines:1648300): Gtk-CRITICAL **: 18:01:03.583: Allocation height too small. Tried to allocate 899x0, but AdwViewSwitcherBar 0x17b62f0 needs at least 899x45.

(headlines:1648300): Gtk-CRITICAL **: 18:01:03.583: Allocation height too small. Tried to allocate 899x0, but GtkActionBar 0x17b6480 needs at least 899x45.

(headlines:1648300): Gtk-CRITICAL **: 18:01:03.583: Allocation height too small. Tried to allocate 899x0, but GtkRevealer 0x17c8290 needs at least 899x45.

(headlines:1648300): Gtk-CRITICAL **: 18:01:03.583: Allocation height too small. Tried to allocate 899x0, but GtkCenterBox 0x17b6610 needs at least 899x45.

(headlines:1648300): Gtk-CRITICAL **: 18:01:03.583: Allocation height too small. Tried to allocate 0x-1, but GtkBox 0x17c07e0 needs at least 0x0.

(headlines:1648300): Gtk-WARNING **: 18:01:03.583: gtk_widget_size_allocate(): attempt to allocate GtkBox box 0x17c07e0 with width 0 and height -1

(headlines:1648300): Gtk-CRITICAL **: 18:01:03.583: Allocation height too small. Tried to allocate 320x-1, but AdwViewSwitcher 0x17b67a0 needs at least 320x44.

(headlines:1648300): Gtk-WARNING **: 18:01:03.583: gtk_widget_size_allocate(): attempt to allocate AdwViewSwitcher viewswitcher 0x17b67a0 with width 300 and height -1

(headlines:1648300): Gtk-CRITICAL **: 18:01:03.583: Allocation height too small. Tried to allocate 0x0, but AdwViewSwitcherButton 0x17d4260 needs at least 0x44.

(headlines:1648300): Gtk-CRITICAL **: 18:01:03.583: Allocation width too small. Tried to allocate 0x0, but AdwViewSwitcherButton 0x17d4260 needs at least 16x0.

(headlines:1648300): Gtk-CRITICAL **: 18:01:03.583: Allocation height too small. Tried to allocate 0x0, but GtkStack 0x179ef90 needs at least 0x44.

(headlines:1648300): Gtk-CRITICAL **: 18:01:03.583: Allocation width too small. Tried to allocate 0x0, but GtkStack 0x179ef90 needs at least 16x0.

(headlines:1648300): Gtk-CRITICAL **: 18:01:03.583: Allocation height too small. Tried to allocate 0x0, but AdwViewSwitcherButton 0x17d4470 needs at least 0x44.

(headlines:1648300): Gtk-CRITICAL **: 18:01:03.583: Allocation width too small. Tried to allocate 0x0, but AdwViewSwitcherButton 0x17d4470 needs at least 16x0.

(headlines:1648300): Gtk-CRITICAL **: 18:01:03.583: Allocation height too small. Tried to allocate 0x0, but GtkStack 0x17d99b0 needs at least 0x44.

(headlines:1648300): Gtk-CRITICAL **: 18:01:03.583: Allocation width too small. Tried to allocate 0x0, but GtkStack 0x17d99b0 needs at least 16x0.

(headlines:1648300): Gtk-CRITICAL **: 18:01:03.583: Allocation height too small. Tried to allocate 0x0, but AdwViewSwitcherButton 0x17d4680 needs at least 0x44.

(headlines:1648300): Gtk-CRITICAL **: 18:01:03.583: Allocation width too small. Tried to allocate 0x0, but AdwViewSwitcherButton 0x17d4680 needs at least 16x0.

(headlines:1648300): Gtk-CRITICAL **: 18:01:03.583: Allocation height too small. Tried to allocate 0x0, but GtkStack 0x17ea3f0 needs at least 0x44.

(headlines:1648300): Gtk-CRITICAL **: 18:01:03.583: Allocation width too small. Tried to allocate 0x0, but GtkStack 0x17ea3f0 needs at least 16x0.

(headlines:1648300): Gtk-CRITICAL **: 18:01:03.583: Allocation height too small. Tried to allocate 0x-1, but GtkBox 0x17c0960 needs at least 0x0.

(headlines:1648300): Gtk-WARNING **: 18:01:03.583: gtk_widget_size_allocate(): attempt to allocate GtkBox box 0x17c0960 with width 0 and height -1

(headlines:1648300): Gtk-WARNING **: 18:01:03.604: Allocating size to AdwViewSwitcherBar 0x17b62f0 without calling gtk_widget_measure(). How does the code know the size to allocate?

** (headlines:1648300): WARNING **: 18:01:03.663: Json::CharReader error: * Line 1, Column 1
  Syntax error: value, object or array expected.

Segmentation fault (core dumped)
```
