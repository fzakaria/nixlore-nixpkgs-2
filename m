From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tangram: init at 1.3.1
Date: Sun, 18 Oct 2020 16:47:26 +0000
Message-ID: <100912.c711285093@nixpkgs.nixlore.dev>
In-Reply-To: <100912@nixpkgs.nixlore.dev>
References: <100912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100912#issuecomment-711285093
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar added that, it builds, but I get the same error output.

```
❯ result/bin/re.sonny.Tangram 

(gjs:9224): GLib-GObject-WARNING **: 09:46:07.840: cannot register existing type 'GDBusConnection'

(gjs:9224): GLib-GObject-WARNING **: 09:46:07.840: cannot register existing type 'GInitable'

(gjs:9224): GLib-GObject-CRITICAL **: 09:46:07.841: g_type_interface_add_prerequisite: assertion 'G_TYPE_IS_INTERFACE (interface_type)' failed

(gjs:9224): GLib-CRITICAL **: 09:46:07.841: g_once_init_leave: assertion 'result != 0' failed

(gjs:9224): GLib-GObject-CRITICAL **: 09:46:07.841: g_type_add_interface_static: assertion 'G_TYPE_IS_INSTANTIATABLE (instance_type)' failed

(gjs:9224): GLib-GObject-WARNING **: 09:46:07.841: cannot register existing type 'GAsyncInitable'

(gjs:9224): GLib-GObject-CRITICAL **: 09:46:07.841: g_type_interface_add_prerequisite: assertion 'G_TYPE_IS_INTERFACE (interface_type)' failed

(gjs:9224): GLib-CRITICAL **: 09:46:07.841: g_once_init_leave: assertion 'result != 0' failed

(gjs:9224): GLib-GObject-CRITICAL **: 09:46:07.841: g_type_add_interface_static: assertion 'G_TYPE_IS_INSTANTIATABLE (instance_type)' failed

(gjs:9224): GLib-CRITICAL **: 09:46:07.841: g_once_init_leave: assertion 'result != 0' failed

(gjs:9224): Gjs-WARNING **: 09:46:07.841: JS ERROR: Error: Unsupported type (null), deriving from fundamental (null)
_init@resource:///org/gnome/gjs/modules/core/overrides/Gio.js:473:5
@resource:///org/gnome/gjs/modules/script/package.js:32:13
@result/bin/re.sonny.Tangram:2:1


(gjs:9224): Gjs-CRITICAL **: 09:46:07.841: Script result/bin/re.sonny.Tangram threw an exception
```
