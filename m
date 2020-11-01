From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pidgin: 2.13.0 -> 2.14.1
Date: Sun, 01 Nov 2020 15:59:01 +0000
Message-ID: <102318.c720110408@nixpkgs.nixlore.dev>
In-Reply-To: <102318@nixpkgs.nixlore.dev>
References: <102318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102318#issuecomment-720110408
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 102318` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- pidgin
- purple-matrix

  1 package built:

- libgnt
```
#define _GLIB_GNUC_DO_PRAGMA(x) _Pragma(G_STRINGIFY (x))
[0;1;32m                                ^
[0m[1m<scratch space>:79:6: [0m[0;1;30mnote: [0mexpanded from here[0m
 GCC warning "Deprecated pre-processor symbol, replace with " "G_ADD_PRIVATE"
[0;1;32m     ^
[0m9 warnings generated.
  CC       enum-types.lo
  CC       media.lo
  CC       mediamanager.lo
[1mmediamanager.c:2242:18: [0m[0;1;31merror: [0m[1mincomplete definition of type 'struct _PurpleMediaManager'[0m
        for (i = manager->priv->elements; i && !done;) {
[0;1;32m                 ~~~~~~~^
[0m[1m./media.h:242:8: [0m[0;1;30mnote: [0mforward declaration of 'struct _PurpleMediaManager'[0m
struct _PurpleMediaManager *purple_media_get_manager(PurpleMedia *media);
[0;1;32m       ^
[0m[1mmediamanager.c:2311:9: [0m[0;1;31merror: [0m[1mincomplete definition of type 'struct _PurpleMediaManager'[0m
        manager->priv->device_monitor = gst_device_monitor_new();
[0;1;32m        ~~~~~~~^
[0m[1m./media.h:242:8: [0m[0;1;30mnote: [0mforward declaration of 'struct _PurpleMediaManager'[0m
struct _PurpleMediaManager *purple_media_get_manager(PurpleMedia *media);
[0;1;32m       ^
[0m[1mmediamanager.c:2313:42: [0m[0;1;31merror: [0m[1mincomplete definition of type 'struct _PurpleMediaManager'[0m
        bus = gst_device_monitor_get_bus(manager->priv->device_monitor);
[0;1;32m                                         ~~~~~~~^
[0m[1m./media.h:242:8: [0m[0;1;30mnote: [0mforward declaration of 'struct _PurpleMediaManager'[0m
struct _PurpleMediaManager *purple_media_get_manager(PurpleMedia *media);
[0;1;32m       ^
[0m[1mmediamanager.c:2318:39: [0m[0;1;31merror: [0m[1mincomplete definition of type 'struct _PurpleMediaManager'[0m
        gst_device_monitor_add_filter(manager->priv->device_monitor, NULL, NULL);
[0;1;32m                                      ~~~~~~~^
[0m[1m./media.h:242:8: [0m[0;1;30mnote: [0mforward declaration of 'struct _PurpleMediaManager'[0m
struct _PurpleMediaManager *purple_media_get_manager(PurpleMedia *media);
[0;1;32m       ^
[0m[1mmediamanager.c:2320:34: [0m[0;1;31merror: [0m[1mincomplete definition of type 'struct _PurpleMediaManager'[0m
        gst_device_monitor_start(manager->priv->device_monitor);
[0;1;32m                                 ~~~~~~~^
[0m[1m./media.h:242:8: [0m[0;1;30mnote: [0mforward declaration of 'struct _PurpleMediaManager'[0m
struct _PurpleMediaManager *purple_media_get_manager(PurpleMedia *media);
[0;1;32m       ^
[0m[1mmediamanager.c:2322:44: [0m[0;1;31merror: [0m[1mincomplete definition of type 'struct _PurpleMediaManager'[0m
        i = gst_device_monitor_get_devices(manager->priv->device_monitor);
[0;1;32m                                           ~~~~~~~^
[0m[1m./media.h:242:8: [0m[0;1;30mnote: [0mforward declaration of 'struct _PurpleMediaManager'[0m
struct _PurpleMediaManager *purple_media_get_manager(PurpleMedia *media);
[0;1;32m       ^
[0m[1mmediamanager.c:2339:18: [0m[0;1;31merror: [0m[1mincomplete definition of type 'struct _PurpleMediaManager'[0m
        for (i = manager->priv->elements; i; i = i->next) {
[0;1;32m                 ~~~~~~~^
[0m[1m./media.h:242:8: [0m[0;1;30mnote: [0mforward declaration of 'struct _PurpleMediaManager'[0m
struct _PurpleMediaManager *purple_media_get_manager(PurpleMedia *media);
[0;1;32m       ^
[0m7 errors generated.
make[4]: *** [Makefile:1159: mediamanager.lo] Error 1
make[4]: Leaving directory '/private/tmp/nix-build-pidgin-2.14.1.drv-0/pidgin-2.14.1/libpurple'
make[3]: *** [Makefile:1272: all-recursive] Error 1
make[3]: Leaving directory '/private/tmp/nix-build-pidgin-2.14.1.drv-0/pidgin-2.14.1/libpurple'
make[2]: *** [Makefile:893: all] Error 2
make[2]: Leaving directory '/private/tmp/nix-build-pidgin-2.14.1.drv-0/pidgin-2.14.1/libpurple'
make[1]: *** [Makefile:638: all-recursive] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-pidgin-2.14.1.drv-0/pidgin-2.14.1'
make: *** [Makefile:542: all] Error 2
```
https://termbin.com/a0h4
