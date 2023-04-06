From: "yswtrue" <yswtrue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apptainer Cannot open pixbuf loader module file
Date: Thu, 06 Apr 2023 09:25:55 +0000
Message-ID: <224828.c1498756485@nixpkgs.nixlore.dev>
In-Reply-To: <224828@nixpkgs.nixlore.dev>
References: <224828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224828#issuecomment-1498756485
X-GitHub-Login: yswtrue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And I get this error, can you help me to fix this problem?
```
(nw:2659441): Gtk-WARNING **: 17:11:33.092: Unknown key gtk-overlay-scrolling in /home/yswtrue/.config/gtk-3.0/settings.ini
/lib/x86_64-linux-gnu/libc.so.6: version `GLIBC_2.33' not found (required by /nix/store/dznrcc1ih3ww41nfiykwm67dxn0365j5-gvfs-1.50.3/lib/gvfs/libgvfscommon.so)
Failed to load module: /nix/store/dznrcc1ih3ww41nfiykwm67dxn0365j5-gvfs-1.50.3/lib/gio/modules/libgioremote-volume-monitor.so
/lib/x86_64-linux-gnu/libc.so.6: version `GLIBC_2.33' not found (required by /nix/store/dznrcc1ih3ww41nfiykwm67dxn0365j5-gvfs-1.50.3/lib/gio/modules/libgvfsdbus.so)
Failed to load module: /nix/store/dznrcc1ih3ww41nfiykwm67dxn0365j5-gvfs-1.50.3/lib/gio/modules/libgvfsdbus.so

(nw:2659441): Gtk-WARNING **: 17:11:33.109: Theme parsing error: gtk.css:3376:25: 'font-feature-settings' is not a valid property name
libva error: vaGetDriverNameByIndex() failed with unknown libva error, driver_name = (null)
[2659488:2659488:0406/171133.866014:ERROR:sandbox_linux.cc(376)] InitializeSandbox() called with multiple threads in process gpu-process.
[2659493:2659497:0406/171134.693044:ERROR:cert_verify_proc_builtin.cc(559)] No net_fetcher for performing AIA chasing.

(nw:2659441): Gtk-WARNING **: 17:11:36.427: Could not load a pixbuf from icon theme.
This may indicate that pixbuf loaders or the mime database could not be found.
**
Gtk:ERROR:../../../../gtk/gtkiconhelper.c:494:ensure_surface_for_gicon: assertion failed (error == NULL): Failed to load /run/current-system/sw/share/icons/breeze-dark/status/16/image-missing.svg: Unable to load image-loading module: /nix/store/0gpxzb4044hqgrcpshpgaxn2asi2ykdb-librsvg-2.55.1/lib/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-svg.so: /lib/x86_64-linux-gnu/libm.so.6: version `GLIBC_2.29' not found (required by /nix/store/0gpxzb4044hqgrcpshpgaxn2asi2ykdb-librsvg-2.55.1/lib/librsvg-2.so.2) (gdk-pixbuf-error-quark, 5)
Cannot upload crash dump: cannot exec /usr/bin/wget

Unexpected crash report id length
Failed to get crash dump id.
Report Id: 
fish: Job 1, 'apptainer exec -B /nix/store -B…' terminated by signal SIGABRT (Abort)

```
