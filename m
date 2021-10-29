From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shutter: 0.99 -> 0.99.2
Date: Fri, 29 Oct 2021 12:46:33 +0000
Message-ID: <143444.r792994048@nixpkgs.nixlore.dev>
In-Reply-To: <143444@nixpkgs.nixlore.dev>
References: <143444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143444#pullrequestreview-792994048
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

No longer launches on x86_64 NixOS.

```
Subroutine Pango::Layout::set_text redefined at /nix/store/qv91f0kfgsrl1mx9dihdg4f641vfx7sy-perl5.34.0-Gtk3-0.037/lib/perl5/site_perl/5.34.0/Gtk3.pm line 2260.
	require Gtk3.pm called at /nix/store/lbiss5lcn1rfxqrna853qi11nziw597c-shutter-0.99.2/bin/.shutter-wrapped line 72
	Shutter::App::BEGIN() called at /nix/store/qv91f0kfgsrl1mx9dihdg4f641vfx7sy-perl5.34.0-Gtk3-0.037/lib/perl5/site_perl/5.34.0/Gtk3.pm line 2260
	eval {...} called at /nix/store/qv91f0kfgsrl1mx9dihdg4f641vfx7sy-perl5.34.0-Gtk3-0.037/lib/perl5/site_perl/5.34.0/Gtk3.pm line 2260
Subroutine Pango::Layout::set_markup redefined at /nix/store/qv91f0kfgsrl1mx9dihdg4f641vfx7sy-perl5.34.0-Gtk3-0.037/lib/perl5/site_perl/5.34.0/Gtk3.pm line 2266.
	require Gtk3.pm called at /nix/store/lbiss5lcn1rfxqrna853qi11nziw597c-shutter-0.99.2/bin/.shutter-wrapped line 72
	Shutter::App::BEGIN() called at /nix/store/qv91f0kfgsrl1mx9dihdg4f641vfx7sy-perl5.34.0-Gtk3-0.037/lib/perl5/site_perl/5.34.0/Gtk3.pm line 2266
	eval {...} called at /nix/store/qv91f0kfgsrl1mx9dihdg4f641vfx7sy-perl5.34.0-Gtk3-0.037/lib/perl5/site_perl/5.34.0/Gtk3.pm line 2266
GLib-GObject-CRITICAL **: g_boxed_type_register_static: assertion 'g_type_from_name (name) == 0' failed at /nix/store/7gj5276nzikplypnwq7q2b0nk88i5hh3-perl5.34.0-Glib-Object-Introspection-0.049/lib/perl5/site_perl/5.34.0/x86_64-linux-thread-multi/Glib/Object/Introspection.pm line 110.
 at /nix/store/qv91f0kfgsrl1mx9dihdg4f641vfx7sy-perl5.34.0-Gtk3-0.037/lib/perl5/site_perl/5.34.0/Gtk3.pm line 489.
	Gtk3::import("Gtk3", "-init") called at /nix/store/lbiss5lcn1rfxqrna853qi11nziw597c-shutter-0.99.2/bin/.shutter-wrapped line 72
	Shutter::App::BEGIN() called at /nix/store/lbiss5lcn1rfxqrna853qi11nziw597c-shutter-0.99.2/bin/.shutter-wrapped line 72
	eval {...} called at /nix/store/lbiss5lcn1rfxqrna853qi11nziw597c-shutter-0.99.2/bin/.shutter-wrapped line 72
GLib-CRITICAL **: g_once_init_leave: assertion 'result != 0' failed at /nix/store/7gj5276nzikplypnwq7q2b0nk88i5hh3-perl5.34.0-Glib-Object-Introspection-0.049/lib/perl5/site_perl/5.34.0/x86_64-linux-thread-multi/Glib/Object/Introspection.pm line 110.
 at /nix/store/qv91f0kfgsrl1mx9dihdg4f641vfx7sy-perl5.34.0-Gtk3-0.037/lib/perl5/site_perl/5.34.0/Gtk3.pm line 489.
	Gtk3::import("Gtk3", "-init") called at /nix/store/lbiss5lcn1rfxqrna853qi11nziw597c-shutter-0.99.2/bin/.shutter-wrapped line 72
	Shutter::App::BEGIN() called at /nix/store/lbiss5lcn1rfxqrna853qi11nziw597c-shutter-0.99.2/bin/.shutter-wrapped line 72
	eval {...} called at /nix/store/lbiss5lcn1rfxqrna853qi11nziw597c-shutter-0.99.2/bin/.shutter-wrapped line 72
GLib-GObject-CRITICAL **: g_boxed_type_register_static: assertion 'g_type_from_name (name) == 0' failed at /nix/store/7gj5276nzikplypnwq7q2b0nk88i5hh3-perl5.34.0-Glib-Object-Introspection-0.049/lib/perl5/site_perl/5.34.0/x86_64-linux-thread-multi/Glib/Object/Introspection.pm line 110.
 at /nix/store/qv91f0kfgsrl1mx9dihdg4f641vfx7sy-perl5.34.0-Gtk3-0.037/lib/perl5/site_perl/5.34.0/Gtk3.pm line 489.
	Gtk3::import("Gtk3", "-init") called at /nix/store/lbiss5lcn1rfxqrna853qi11nziw597c-shutter-0.99.2/bin/.shutter-wrapped line 72
	Shutter::App::BEGIN() called at /nix/store/lbiss5lcn1rfxqrna853qi11nziw597c-shutter-0.99.2/bin/.shutter-wrapped line 72
	eval {...} called at /nix/store/lbiss5lcn1rfxqrna853qi11nziw597c-shutter-0.99.2/bin/.shutter-wrapped line 72
GLib-CRITICAL **: g_once_init_leave: assertion 'result != 0' failed at /nix/store/7gj5276nzikplypnwq7q2b0nk88i5hh3-perl5.34.0-Glib-Object-Introspection-0.049/lib/perl5/site_perl/5.34.0/x86_64-linux-thread-multi/Glib/Object/Introspection.pm line 110.
 at /nix/store/qv91f0kfgsrl1mx9dihdg4f641vfx7sy-perl5.34.0-Gtk3-0.037/lib/perl5/site_perl/5.34.0/Gtk3.pm line 489.
	Gtk3::import("Gtk3", "-init") called at /nix/store/lbiss5lcn1rfxqrna853qi11nziw597c-shutter-0.99.2/bin/.shutter-wrapped line 72
	Shutter::App::BEGIN() called at /nix/store/lbiss5lcn1rfxqrna853qi11nziw597c-shutter-0.99.2/bin/.shutter-wrapped line 72
	eval {...} called at /nix/store/lbiss5lcn1rfxqrna853qi11nziw597c-shutter-0.99.2/bin/.shutter-wrapped line 72
GLib-GObject-CRITICAL **: g_boxed_type_register_static: assertion 'g_type_from_name (name) == 0' failed at /nix/store/7gj5276nzikplypnwq7q2b0nk88i5hh3-perl5.34.0-Glib-Object-Introspection-0.049/lib/perl5/site_perl/5.34.0/x86_64-linux-thread-multi/Glib/Object/Introspection.pm line 110.
 at /nix/store/qv91f0kfgsrl1mx9dihdg4f641vfx7sy-perl5.34.0-Gtk3-0.037/lib/perl5/site_perl/5.34.0/Gtk3.pm line 489.
	Gtk3::import("Gtk3", "-init") called at /nix/store/lbiss5lcn1rfxqrna853qi11nziw597c-shutter-0.99.2/bin/.shutter-wrapped line 72
	Shutter::App::BEGIN() called at /nix/store/lbiss5lcn1rfxqrna853qi11nziw597c-shutter-0.99.2/bin/.shutter-wrapped line 72
	eval {...} called at /nix/store/lbiss5lcn1rfxqrna853qi11nziw597c-shutter-0.99.2/bin/.shutter-wrapped line 72
GLib-CRITICAL **: g_once_init_leave: assertion 'result != 0' failed at /nix/store/7gj5276nzikplypnwq7q2b0nk88i5hh3-perl5.34.0-Glib-Object-Introspection-0.049/lib/perl5/site_perl/5.34.0/x86_64-linux-thread-multi/Glib/Object/Introspection.pm line 110.
 at /nix/store/qv91f0kfgsrl1mx9dihdg4f641vfx7sy-perl5.34.0-Gtk3-0.037/lib/perl5/site_perl/5.34.0/Gtk3.pm line 489.
	Gtk3::import("Gtk3", "-init") called at /nix/store/lbiss5lcn1rfxqrna853qi11nziw597c-shutter-0.99.2/bin/.shutter-wrapped line 72
	Shutter::App::BEGIN() called at /nix/store/lbiss5lcn1rfxqrna853qi11nziw597c-shutter-0.99.2/bin/.shutter-wrapped line 72
	eval {...} called at /nix/store/lbiss5lcn1rfxqrna853qi11nziw597c-shutter-0.99.2/bin/.shutter-wrapped line 72
Gtk3::ImageView version 10 required--this is only version 9 at /nix/store/lbiss5lcn1rfxqrna853qi11nziw597c-shutter-0.99.2/bin/.shutter-wrapped line 74.
	Shutter::App::BEGIN() called at /nix/store/lbiss5lcn1rfxqrna853qi11nziw597c-shutter-0.99.2/bin/.shutter-wrapped line 74
	eval {...} called at /nix/store/lbiss5lcn1rfxqrna853qi11nziw597c-shutter-0.99.2/bin/.shutter-wrapped line 74
BEGIN failed--compilation aborted at /nix/store/lbiss5lcn1rfxqrna853qi11nziw597c-shutter-0.99.2/bin/.shutter-wrapped line 74.
```
