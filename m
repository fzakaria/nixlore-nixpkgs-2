From: "b12f" <b12f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: telegram-desktop crashes on startup
Date: Mon, 15 Nov 2021 10:16:37 +0000
Message-ID: <137659.c968738955@nixpkgs.nixlore.dev>
In-Reply-To: <137659@nixpkgs.nixlore.dev>
References: <137659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137659#issuecomment-968738955
X-GitHub-Login: b12f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't crash completely for me, just doesn't open:


```
(.telegram-desktop-wrapped:56345): GLib-GObject-WARNING **: 11:13:30.790: cannot register existing type 'GtkWidget'

(.telegram-desktop-wrapped:56345): GLib-GObject-CRITICAL **: 11:13:30.790: g_type_add_interface_static: assertion 'G_TYPE_IS_INSTANTIATABLE (instance_type)' failed

(.telegram-desktop-wrapped:56345): GLib-GObject-WARNING **: 11:13:30.790: cannot register existing type 'GtkBuildable'

(.telegram-desktop-wrapped:56345): GLib-GObject-CRITICAL **: 11:13:30.790: g_type_interface_add_prerequisite: assertion 'G_TYPE_IS_INTERFACE (interface_type)' failed

(.telegram-desktop-wrapped:56345): GLib-CRITICAL **: 11:13:30.790: g_once_init_leave: assertion 'result != 0' failed

(.telegram-desktop-wrapped:56345): GLib-GObject-CRITICAL **: 11:13:30.790: g_type_add_interface_static: assertion 'G_TYPE_IS_INSTANTIATABLE (instance_type)' failed

(.telegram-desktop-wrapped:56345): GLib-GObject-CRITICAL **: 11:13:30.790: g_type_register_static: assertion 'parent_type > 0' failed
```

Hangs here
