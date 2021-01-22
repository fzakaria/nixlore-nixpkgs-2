From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nautilus: webdav share not mounted via point-and-click
Date: Fri, 22 Jan 2021 13:43:15 +0000
Message-ID: <110477.c765405078@nixpkgs.nixlore.dev>
In-Reply-To: <110477@nixpkgs.nixlore.dev>
References: <110477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110477#issuecomment-765405078
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Anything in the journal/if you kill nautilus and run it in a terminal using `env G_MESSAGES_DEBUG=all nautilus`?

This is what I get. When I click on the network share and get the error message nothing appears in the terminal.

```
(org.gnome.Nautilus:6913): GLib-GIO-DEBUG: 14:38:23.768: _g_io_module_get_default: Found default implementation gvfs (GDaemonVfs) for ?gio-vfs?
Tracker-INFO: 14:38:23.777: Loading ontologies from database.
Tracker-INFO: 14:38:23.778: Applying ontologies from /nix/store/lzbwqzffjgr4mzmy3nmln978qix4nszc-nautilus-3.38.2/share/nautilus/ontology to existing database
Tracker-INFO: 14:38:23.779: Current and DB locales match: 'C'
(org.gnome.Nautilus:6913): GLib-DEBUG: 14:38:23.808: unsetenv() is not thread-safe and should not be used after threads are created
(org.gnome.Nautilus:6913): Gtk-DEBUG: 14:38:23.808: Connecting to session manager
(org.gnome.Nautilus:6913): GLib-GIO-DEBUG: 14:38:23.810: _g_io_module_get_default: Found default implementation dconf (DConfSettingsBackend) for ‘gsettings-backend’
(org.gnome.Nautilus:6913): dconf-DEBUG: 14:38:23.810: watch_fast: "/org/gnome/nautilus/preferences/" (establishing: 0, active: 0)
(org.gnome.Nautilus:6913): dconf-DEBUG: 14:38:23.810: watch_fast: "/org/gnome/nautilus/compression/" (establishing: 0, active: 0)
(org.gnome.Nautilus:6913): dconf-DEBUG: 14:38:23.810: watch_fast: "/org/gnome/nautilus/window-state/" (establishing: 0, active: 0)
(org.gnome.Nautilus:6913): dconf-DEBUG: 14:38:23.810: watch_fast: "/org/gnome/nautilus/icon-view/" (establishing: 0, active: 0)
(org.gnome.Nautilus:6913): dconf-DEBUG: 14:38:23.810: watch_fast: "/org/gnome/nautilus/list-view/" (establishing: 0, active: 0)
(org.gnome.Nautilus:6913): dconf-DEBUG: 14:38:23.810: watch_fast: "/org/gtk/settings/file-chooser/" (establishing: 0, active: 0)
(org.gnome.Nautilus:6913): dconf-DEBUG: 14:38:23.810: watch_fast: "/org/gnome/desktop/lockdown/" (establishing: 0, active: 0)
(org.gnome.Nautilus:6913): dconf-DEBUG: 14:38:23.810: watch_fast: "/org/gnome/desktop/background/" (establishing: 0, active: 0)
(org.gnome.Nautilus:6913): dconf-DEBUG: 14:38:23.810: watch_fast: "/org/gnome/desktop/interface/" (establishing: 0, active: 0)
(org.gnome.Nautilus:6913): dconf-DEBUG: 14:38:23.810: watch_fast: "/org/freedesktop/tracker/miner/files/" (establishing: 0, active: 0)
(org.gnome.Nautilus:6913): dconf-DEBUG: 14:38:23.810: watch_established: "/org/gnome/nautilus/preferences/" (establishing: 1)
(org.gnome.Nautilus:6913): dconf-DEBUG: 14:38:23.811: watch_established: "/org/gnome/nautilus/compression/" (establishing: 1)
(org.gnome.Nautilus:6913): dconf-DEBUG: 14:38:23.811: watch_established: "/org/gnome/nautilus/window-state/" (establishing: 1)
(org.gnome.Nautilus:6913): dconf-DEBUG: 14:38:23.811: watch_established: "/org/gnome/nautilus/icon-view/" (establishing: 1)
(org.gnome.Nautilus:6913): dconf-DEBUG: 14:38:23.811: watch_established: "/org/gnome/nautilus/list-view/" (establishing: 1)
(org.gnome.Nautilus:6913): dconf-DEBUG: 14:38:23.811: watch_established: "/org/gtk/settings/file-chooser/" (establishing: 1)
(org.gnome.Nautilus:6913): dconf-DEBUG: 14:38:23.811: watch_established: "/org/gnome/desktop/lockdown/" (establishing: 1)
(org.gnome.Nautilus:6913): dconf-DEBUG: 14:38:23.811: watch_established: "/org/gnome/desktop/background/" (establishing: 1)
(org.gnome.Nautilus:6913): dconf-DEBUG: 14:38:23.811: watch_established: "/org/gnome/desktop/interface/" (establishing: 1)
(org.gnome.Nautilus:6913): dconf-DEBUG: 14:38:23.811: watch_established: "/org/freedesktop/tracker/miner/files/" (establishing: 1)
(org.gnome.Nautilus:6913): dconf-DEBUG: 14:38:23.817: watch_fast: "/org/gnome/desktop/lockdown/" (establishing: 0, active: 1)
(org.gnome.Nautilus:6913): dconf-DEBUG: 14:38:23.925: change_fast
(org.gnome.Nautilus:6913): dconf-DEBUG: 14:38:23.925: change_notify: /org/gnome/nautilus/preferences/search-filter-time-type
(org.gnome.Nautilus:6913): dconf-DEBUG: 14:38:23.925: change_fast
(org.gnome.Nautilus:6913): dconf-DEBUG: 14:38:23.925: change_notify: /org/gnome/nautilus/preferences/search-filter-time-type
(org.gnome.Nautilus:6913): dconf-DEBUG: 14:38:23.965: change_fast
(org.gnome.Nautilus:6913): dconf-DEBUG: 14:38:23.965: change_notify: /org/gnome/nautilus/preferences/default-folder-viewer
(org.gnome.Nautilus:6913): dconf-DEBUG: 14:38:24.113: watch_fast: "/org/gnome/desktop/thumbnailers/" (establishing: 0, active: 0)
(org.gnome.Nautilus:6913): dconf-DEBUG: 14:38:24.114: watch_established: "/org/gnome/desktop/thumbnailers/" (establishing: 1)
(org.gnome.Nautilus:6913): dconf-DEBUG: 14:38:27.935: change_fast
(org.gnome.Nautilus:6913): dconf-DEBUG: 14:38:27.935: change_notify: /org/gnome/nautilus/preferences/search-filter-time-type
(org.gnome.Nautilus:6913): dconf-DEBUG: 14:38:27.935: change_fast
(org.gnome.Nautilus:6913): dconf-DEBUG: 14:38:27.935: change_notify: /org/gnome/nautilus/preferences/search-filter-time-type
(org.gnome.Nautilus:6913): Tracker-DEBUG: 14:38:53.641: Freed 1 readonly interfaces
```
