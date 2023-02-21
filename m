From: "Krutonium" <Krutonium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Celeste
Date: Tue, 21 Feb 2023 12:17:22 +0000
Message-ID: <215322.c1438383639@nixpkgs.nixlore.dev>
In-Reply-To: <215322@nixpkgs.nixlore.dev>
References: <215322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215322#issuecomment-1438383639
X-GitHub-Login: Krutonium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update:
When I attempted to syncronize my Dropbox, I went to select a local folder to sync and it crashed with
```
thread 'main' panicked at 'called `Result::unwrap()` on an `Err` value: MethodError(OwnedErrorName(ErrorName(Str(Owned("org.freedesktop.DBus.Error.ServiceUnknown")))), Some("The name com.hunterwittenborn.Celeste.App was not provided by any .service files"), Msg { type: Error, sender: UniqueName(Str(Borrowed("org.freedesktop.DBus"))), reply-serial: 268, body: Signature("s") })', celeste-tray/src/main.rs:77:25
stack backtrace:
   0: rust_begin_unwind
   1: core::panicking::panic_fmt
   2: core::result::unwrap_failed
   3: <O as gtk::auto::menu_item::GtkMenuItemExt>::connect_activate::activate_trampoline
   4: g_closure_invoke
   5: signal_emit_unlocked_R.isra.0
   6: g_signal_emit_valist
   7: g_signal_emit
   8: item_activated
   9: g_closure_invoke
  10: signal_emit_unlocked_R.isra.0
  11: g_signal_emit_valist
  12: g_signal_emit
  13: dbusmenu_menuitem_handle_event
  14: event_local_handler
  15: g_timeout_dispatch
  16: g_main_context_dispatch
  17: g_main_context_iterate.constprop.0
  18: g_main_context_iteration
  19: gtk_main_iteration_do
  20: gtk::auto::functions::main_iteration_do
  21: celeste_tray::main
  ```
  I don't know enough about Rust (Or DBUS?) to be helpeful with this one https://github.com/hwittenborn/celeste/blob/main/celeste-tray/src/main.rs#L77
