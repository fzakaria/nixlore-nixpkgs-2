From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pango,gtk3,gtk4,libadwaita: update
Date: Sat, 01 Jan 2022 21:01:04 +0000
Message-ID: <152948.c1003616985@nixpkgs.nixlore.dev>
In-Reply-To: <152948@nixpkgs.nixlore.dev>
References: <152948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152948#issuecomment-1003616985
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gnome-todo` is also broken like `notejot`:

```
(gnome-todo:171718): Gtk-CRITICAL **: 21:59:03.455: Error building template class 'GtdWindow' for an instance of type 'GtdWindow': .:0:0 Invalid property: AdwLeaflet.can-swipe-back

(gnome-todo:171718): Gtk-CRITICAL **: 21:59:03.455: gtk_list_box_bind_model: assertion 'GTK_IS_LIST_BOX (box)' failed

(gnome-todo:171718): Gtk-CRITICAL **: 21:59:03.455: gtk_menu_button_set_menu_model: assertion 'GTK_IS_MENU_BUTTON (menu_button)' failed

(gnome-todo:171718): Gtk-CRITICAL **: 21:59:03.455: gtk_menu_button_get_popover: assertion 'GTK_IS_MENU_BUTTON (menu_button)' failed

(gnome-todo:171718): Adwaita-WARNING **: 21:59:03.456: Using GtkSettings:gtk-application-prefer-dark-theme with libadwaita is unsupported. Please use AdwStyleManager:color-scheme instead.

(gnome-todo:171718): Adwaita-WARNING **: 21:59:03.457: Using GtkSettings:gtk-application-prefer-dark-theme with libadwaita is unsupported. Please use AdwStyleManager:color-scheme instead.

(gnome-todo:171718): Gtk-CRITICAL **: 21:59:03.457: gtk_popover_menu_add_child: assertion 'GTK_IS_POPOVER_MENU (popover)' failed

(gnome-todo:171718): Gtk-CRITICAL **: 21:59:03.480: gtk_stack_add_named: assertion 'GTK_IS_STACK (stack)' failed

(gnome-todo:171718): Gtk-CRITICAL **: 21:59:03.507: gtk_stack_add_named: assertion 'GTK_IS_STACK (stack)' failed

```
