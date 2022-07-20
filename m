From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam not updated
Date: Wed, 20 Jul 2022 04:49:06 +0000
Message-ID: <181904.c1189825734@nixpkgs.nixlore.dev>
In-Reply-To: <181904@nixpkgs.nixlore.dev>
References: <181904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181904#issuecomment-1189825734
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> did you install steam through `nix-env`?

no. i installed it with

`programs.steam.enable = true;`

Here is the terminal output of Steam starting:

```
[davidak@gaming:~]$ steam
steam.sh[49773]: Running Steam on nixos 22.05 64-bit
steam.sh[49773]: STEAM_RUNTIME is enabled automatically
setup.sh[49854]: Steam runtime environment up-to-date!
run.sh[49866]: Warning: An unexpected error occurred while executing "/sbin/ldconfig -XNv", the exit status was 127
steam.sh[49773]: Steam client's requirements are satisfied
[2022-07-20 06:41:34] Startup - updater built Dec 16 2021 22:39:04
Installing breakpad exception handler for appid(steam)/version(1639697812)
[2022-07-20 06:41:34] Loading cached metrics from disk (/home/davidak/.local/share/Steam/package/steam_client_metrics.bin)
[2022-07-20 06:41:34] Using the following download hosts for Public, Realm steamglobal
[2022-07-20 06:41:34] 1. https://cdn.cloudflare.steamstatic.com, /client/, Realm 'steamglobal', weight was 100, source = 'update_hosts_cached.vdf'
[2022-07-20 06:41:34] 2. https://cdn.akamai.steamstatic.com, /client/, Realm 'steamglobal', weight was 100, source = 'update_hosts_cached.vdf'
[2022-07-20 06:41:34] 3. http://media.steampowered.com, /client/, Realm 'steamglobal', weight was 1, source = 'baked in'
Installing breakpad exception handler for appid(steam)/version(1639697812)
[2022-07-20 06:41:34] uninstalled manifest found in /home/davidak/.local/share/Steam/package/steam_client_ubuntu12 (1).
[2022-07-20 06:41:34] Found pending update
[2022-07-20 06:41:34] Installing update...
Installing breakpad exception handler for appid(steam)/version(1639697812)
Installing breakpad exception handler for appid(steam)/version(1639697812)
Installing breakpad exception handler for appid(steam)/version(1639697812)
Installing breakpad exception handler for appid(steam)/version(1639697812)
Installing breakpad exception handler for appid(steam)/version(1639697812)
[2022-07-20 06:41:34] Extracting package...
Installing breakpad exception handler for appid(steam)/version(1639697812)
Installing breakpad exception handler for appid(steam)/version(1639697812)
Installing breakpad exception handler for appid(steam)/version(1639697812)
Installing breakpad exception handler for appid(steam)/version(1639697812)
Installing breakpad exception handler for appid(steam)/version(1639697812)
Installing breakpad exception handler for appid(steam)/version(1639697812)
Installing breakpad exception handler for appid(steam)/version(1639697812)
Installing breakpad exception handler for appid(steam)/version(1639697812)
Installing breakpad exception handler for appid(steam)/version(1639697812)
Installing breakpad exception handler for appid(steam)/version(1639697812)
Installing breakpad exception handler for appid(steam)/version(1639697812)
Installing breakpad exception handler for appid(steam)/version(1639697812)
Installing breakpad exception handler for appid(steam)/version(1639697812)
Installing breakpad exception handler for appid(steam)/version(1639697812)
Installing breakpad exception handler for appid(steam)/version(1639697812)
Installing breakpad exception handler for appid(steam)/version(1639697812)
Installing breakpad exception handler for appid(steam)/version(1639697812)
Installing breakpad exception handler for appid(steam)/version(1639697812)
[2022-07-20 06:41:40] Error: Failed to create symlink 15 (package/tmp/ubuntu12_32/video/libavcodec.so.58_ -> ../libavcodec.so.58) - errno=17
[2022-07-20 06:41:40] Error: Failed to unzip package (/home/davidak/.local/share/Steam/package/bins_codecs_ubuntu12.zip.vz.16d63b88a1391f8d98600006352b69acc851b1d0_5639170).
[2022-07-20 06:41:40] Verifying installation...
[2022-07-20 06:41:40] Verification complete
Loaded SDL version 2.0.19-6963453
Installing breakpad exception handler for appid(steam)/version(1639697812)
steamwebhelper.sh[49979]: Runtime for steamwebhelper: defaulting to /home/davidak/.local/share/Steam/ubuntu12_64/steam-runtime-heavy
Installing breakpad exception handler for appid(steam)/version(1639697812)
Installing breakpad exception handler for appid(steam)/version(1639697812)
Installing breakpad exception handler for appid(steam)/version(1639697812)
Installing breakpad exception handler for appid(steam)/version(1639697812)
Installing breakpad exception handler for appid(steam)/version(1639697812)
Installing breakpad exception handler for appid(steam)/version(1639697812)
Installing breakpad exception handler for appid(steam)/version(1639697812)
Installing breakpad exception handler for appid(steam)/version(1639697812)
Installing breakpad exception handler for appid(steam)/version(1639697812)
Installing breakpad exception handler for appid(steam)/version(1639697812)
Installing breakpad exception handler for appid(steam)/version(1639697812)
Installing breakpad exception handler for appid(steam)/version(1639697812)
Installing breakpad exception handler for appid(steam)/version(1639697812)
CAppInfoCacheReadFromDiskThread took 123 milliseconds to initialize
Installing breakpad exception handler for appid(steam)/version(1639697812)
Installing breakpad exception handler for appid(steam)/version(1639697812)
Installing breakpad exception handler for appid(steam)/version(1639697812)
Installing breakpad exception handler for appid(steam)/version(1639697812)
Proceed to auto login
Opted-in Controller Mask for AppId 0: 1

(steam:49889): Gtk-WARNING **: 06:41:41.279: gtk_disable_setlocale() must be called before gtk_init()
local (potentially out of sync) copy of roaming config loaded - 1162 bytes.
Local Device Found
  type: 054c 05c4
  path: /dev/hidraw5
  serial_number: 1c:96:5a:00:e3:0e - 0
  Manufacturer: Sony Computer Entertainment
  Product:      Wireless Controller
  Release:      100
  Interface:    0

!! Steam controller device opened for index 0.

(steam:49889): GLib-GObject-WARNING **: 06:41:41.435: ../gobject/gsignal.c:2613: signal 'child-added' is invalid for instance '0x58394070' of type 'GtkMenu'
/nix/store/dlbxda8i2785x0dld98yxwly9xx5q3za-gvfs-1.50.2/lib/gio/modules/libgvfsdbus.so: wrong ELF class: ELFCLASS64
Failed to load module: /nix/store/dlbxda8i2785x0dld98yxwly9xx5q3za-gvfs-1.50.2/lib/gio/modules/libgvfsdbus.so
Installing breakpad exception handler for appid(steam)/version(1639697812)
Installing breakpad exception handler for appid(steam)/version(1639697812)
DS4 Controller calibration:
  Sensor 0: bias 2, sensitivity 1.9506  Sensor 1: bias 0, sensitivity 1.9567  Sensor 2: bias 0, sensitivity 1.9548  Sensor 3: bias 18, sensitivity 2.0545  Sensor 4: bias 329, sensitivity 2.0324  Sensor 5: bias -268, sensitivity 2.0465
Steam Controller reserving XInput slot 0
Installing breakpad exception handler for appid(steam)/version(1639697812)
roaming config store loaded successfully - 1162 bytes.
migrating temporary roaming config store
Installing breakpad exception handler for appid(steam)/version(1639697812)
BRefreshApplicationsInLibrary 1: 5ms
Set Account Config Sets 0 0 0
BYieldingQueryAccountsRegisteredToController
Installing breakpad exception handler for appid(steam)/version(1639697812)
ExecCommandLine: "'/home/davidak/.local/share/Steam/ubuntu12_32/steam'"
Installing breakpad exception handler for appid(steam)/version(1639697812)
System startup time: 2.93 seconds
CClientJobFetchPersonalizationFileID
Opted-in Controller Mask for AppId 413080: 1
BuildCompleteAppOverviewChange: 283
RegisterForAppOverview 1: 8ms
RegisterForAppOverview 2: 9ms
```

Closing Steam

```
Exiting workitem thread

(steam:49889): GLib-GObject-CRITICAL **: 06:41:54.978: g_object_unref: assertion 'G_IS_OBJECT (object)' failed

(steam:49889): GLib-GObject-WARNING **: 06:41:54.979: invalid (NULL) pointer instance

(steam:49889): GLib-GObject-CRITICAL **: 06:41:54.979: g_signal_handlers_disconnect_matched: assertion 'G_TYPE_CHECK_INSTANCE (instance)' failed

(steam:49889): GLib-GObject-CRITICAL **: 06:41:54.979: g_object_unref: assertion 'G_IS_OBJECT (object)' failed
[2022-07-20 06:41:55] Shutdown
```

Anything else i can check?
