From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Steam: Unable to start Cookie Clicker again
Date: Thu, 01 Jun 2023 15:27:42 +0000
Message-ID: <235405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235405
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When i have run Cookie Clicker once, i can't run it a second time. I have to restart Steam.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Start Steam
2. Start Cookie Clicker
3. Exit the game
7. Start the game again. It will not start

When i close Steam and start it again, i can start the game. It's annoying to restart Steam for this game.

### Expected behavior
Game always starts

### Additional context

The relevant error from Steam terminal output is:

`bwrap: Can't bind mount /oldroot/etc/resolv.conf on /newroot/etc/resolv.conf: Unable to mount source on destination: No such file or directory`

  Full terminal output of failed and working case
Terminal output of Steam when starting the game again:
```
GameAction [AppID 1454400, ActionID 6] : LaunchApp changed task to ProcessingInstallScript with ""
GameAction [AppID 1454400, ActionID 6] : LaunchApp changed task to SynchronizingCloud with ""
GameAction [AppID 1454400, ActionID 6] : LaunchApp changed task to SynchronizingControllerConfig with ""
GameAction [AppID 1454400, ActionID 6] : LaunchApp changed task to SiteLicenseSeatCheckout with ""
GameAction [AppID 1454400, ActionID 6] : LaunchApp changed task to CreatingProcess with ""
GameAction [AppID 1454400, ActionID 6] : LaunchApp waiting for user response to CreatingProcess ""
GameAction [AppID 1454400, ActionID 6] : LaunchApp continues with user response "CreatingProcess"
/bin/sh\0-c\0/home/davidak/.local/share/Steam/ubuntu12_32/reaper SteamLaunch AppId=1454400 -- /home/davidak/.local/share/Steam/ubuntu12_32/steam-launch-wrapper -- '/home/davidak/.local/share/Steam/steamapps/common/SteamLinuxRuntime_sniper'/_v2-entry-point --verb=waitforexitandrun -- '/home/davidak/.local/share/Steam/steamapps/common/Proton 8.0'/proton waitforexitandrun  '/home/davidak/.local/share/Steam/steamapps/common/Cookie Clicker/Cookie Clicker.exe' --in-process-gpu --process-start-args "-disable-features=HardwareMediaKeyHandling"\0
Game process added : AppID 1454400 "/home/davidak/.local/share/Steam/ubuntu12_32/reaper SteamLaunch AppId=1454400 -- /home/davidak/.local/share/Steam/ubuntu12_32/steam-launch-wrapper -- '/home/davidak/.local/share/Steam/steamapps/common/SteamLinuxRuntime_sniper'/_v2-entry-point --verb=waitforexitandrun -- '/home/davidak/.local/share/Steam/steamapps/common/Proton 8.0'/proton waitforexitandrun  '/home/davidak/.local/share/Steam/steamapps/common/Cookie Clicker/Cookie Clicker.exe' --in-process-gpu --process-start-args "-disable-features=HardwareMediaKeyHandling"", ProcID 412784, IP 0.0.0.0:0
chdir /home/davidak/.local/share/Steam/steamapps/common/Cookie Clicker
ERROR: ld.so: object '/home/davidak/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
GameAction [AppID 1454400, ActionID 6] : LaunchApp changed task to WaitingGameWindow with ""
ERROR: ld.so: object '/home/davidak/.local/share/Steam/ubuntu12_64/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS64): ignored.
ERROR: ld.so: object '/home/davidak/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
ERROR: ld.so: object '/home/davidak/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
ERROR: ld.so: object '/home/davidak/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
GameAction [AppID 1454400, ActionID 6] : LaunchApp changed task to Completed with ""
pressure-vessel-wrap[412785]: W: Found more than one possible libdrm data directory from provider
/nix/store/w404s6jvsybzc42xmximnadswyr6km8c-dconf-0.40.0-lib/lib/gio/modules/libdconfsettings.so: undefined symbol: g_hash_table_get_keys_as_array
Failed to load module: /nix/store/w404s6jvsybzc42xmximnadswyr6km8c-dconf-0.40.0-lib/lib/gio/modules/libdconfsettings.so
/nix/store/m2czyhv0h4ayrszp1jp9s06s3w9qw61s-glib-networking-2.74.0/lib/gio/modules/libgiognomeproxy.so: undefined symbol: g_task_get_source_tag
Failed to load module: /nix/store/m2czyhv0h4ayrszp1jp9s06s3w9qw61s-glib-networking-2.74.0/lib/gio/modules/libgiognomeproxy.so
/nix/store/m2czyhv0h4ayrszp1jp9s06s3w9qw61s-glib-networking-2.74.0/lib/gio/modules/libgioenvironmentproxy.so: undefined symbol: g_simple_proxy_resolver_new
Failed to load module: /nix/store/m2czyhv0h4ayrszp1jp9s06s3w9qw61s-glib-networking-2.74.0/lib/gio/modules/libgioenvironmentproxy.so
/nix/store/m2czyhv0h4ayrszp1jp9s06s3w9qw61s-glib-networking-2.74.0/lib/gio/modules/libgiolibproxy.so: undefined symbol: g_task_get_source_tag
Failed to load module: /nix/store/m2czyhv0h4ayrszp1jp9s06s3w9qw61s-glib-networking-2.74.0/lib/gio/modules/libgiolibproxy.so
/nix/store/m2czyhv0h4ayrszp1jp9s06s3w9qw61s-glib-networking-2.74.0/lib/gio/modules/libgiognutls.so: undefined symbol: g_byte_array_steal
Failed to load module: /nix/store/m2czyhv0h4ayrszp1jp9s06s3w9qw61s-glib-networking-2.74.0/lib/gio/modules/libgiognutls.so
/nix/store/k5hbdxacamchnff090vywbgvpjfplplf-gvfs-1.50.3/lib/gvfs/libgvfscommon.so: undefined symbol: g_task_set_source_tag
Failed to load module: /nix/store/k5hbdxacamchnff090vywbgvpjfplplf-gvfs-1.50.3/lib/gio/modules/libgioremote-volume-monitor.so
/nix/store/k5hbdxacamchnff090vywbgvpjfplplf-gvfs-1.50.3/lib/gvfs/libgvfscommon.so: undefined symbol: g_task_set_source_tag
Failed to load module: /nix/store/k5hbdxacamchnff090vywbgvpjfplplf-gvfs-1.50.3/lib/gio/modules/libgvfsdbus.so
bwrap: Can't bind mount /oldroot/etc/resolv.conf on /newroot/etc/resolv.conf: Unable to mount source on destination: No such file or directory
Game process removed: AppID 1454400 "/home/davidak/.local/share/Steam/ubuntu12_32/reaper SteamLaunch AppId=1454400 -- /home/davidak/.local/share/Steam/ubuntu12_32/steam-launch-wrapper -- '/home/davidak/.local/share/Steam/steamapps/common/SteamLinuxRuntime_sniper'/_v2-entry-point --verb=waitforexitandrun -- '/home/davidak/.local/share/Steam/steamapps/common/Proton 8.0'/proton waitforexitandrun  '/home/davidak/.local/share/Steam/steamapps/common/Cookie Clicker/Cookie Clicker.exe' --in-process-gpu --process-start-args "-disable-features=HardwareMediaKeyHandling"", ProcID 412784 
ThreadGetProcessExitCode: no such process 412786
ThreadGetProcessExitCode: no such process 412785
Uploaded AppInterfaceStats to Steam
```
For comparison, the output when Steam is started fresh and the game starts:
```
GameAction [AppID 1454400, ActionID 1] : LaunchApp changed task to ProcessingInstallScript with ""
GameAction [AppID 1454400, ActionID 1] : LaunchApp changed task to SynchronizingCloud with ""
GameAction [AppID 1454400, ActionID 1] : LaunchApp changed task to SynchronizingControllerConfig with ""
GameAction [AppID 1454400, ActionID 1] : LaunchApp changed task to SiteLicenseSeatCheckout with ""
GameAction [AppID 1454400, ActionID 1] : LaunchApp changed task to CreatingProcess with ""
GameAction [AppID 1454400, ActionID 1] : LaunchApp waiting for user response to CreatingProcess ""
GameAction [AppID 1454400, ActionID 1] : LaunchApp continues with user response "CreatingProcess"
/bin/sh\0-c\0/home/davidak/.local/share/Steam/ubuntu12_32/reaper SteamLaunch AppId=1454400 -- /home/davidak/.local/share/Steam/ubuntu12_32/steam-launch-wrapper -- '/home/davidak/.local/share/Steam/steamapps/common/SteamLinuxRuntime_sniper'/_v2-entry-point --verb=waitforexitandrun -- '/home/davidak/.local/share/Steam/steamapps/common/Proton 8.0'/proton waitforexitandrun  '/home/davidak/.local/share/Steam/steamapps/common/Cookie Clicker/Cookie Clicker.exe' --in-process-gpu --process-start-args "-disable-features=HardwareMediaKeyHandling"\0
Game process added : AppID 1454400 "/home/davidak/.local/share/Steam/ubuntu12_32/reaper SteamLaunch AppId=1454400 -- /home/davidak/.local/share/Steam/ubuntu12_32/steam-launch-wrapper -- '/home/davidak/.local/share/Steam/steamapps/common/SteamLinuxRuntime_sniper'/_v2-entry-point --verb=waitforexitandrun -- '/home/davidak/.local/share/Steam/steamapps/common/Proton 8.0'/proton waitforexitandrun  '/home/davidak/.local/share/Steam/steamapps/common/Cookie Clicker/Cookie Clicker.exe' --in-process-gpu --process-start-args "-disable-features=HardwareMediaKeyHandling"", ProcID 417577, IP 0.0.0.0:0
chdir /home/davidak/.local/share/Steam/steamapps/common/Cookie Clicker
ERROR: ld.so: object '/home/davidak/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
GameAction [AppID 1454400, ActionID 1] : LaunchApp changed task to WaitingGameWindow with ""
ERROR: ld.so: object '/home/davidak/.local/share/Steam/ubuntu12_64/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS64): ignored.
ERROR: ld.so: object '/home/davidak/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
ERROR: ld.so: object '/home/davidak/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
ERROR: ld.so: object '/home/davidak/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
GameAction [AppID 1454400, ActionID 1] : LaunchApp changed task to Completed with ""
pressure-vessel-wrap[417578]: W: Found more than one possible libdrm data directory from provider
/nix/store/w404s6jvsybzc42xmximnadswyr6km8c-dconf-0.40.0-lib/lib/gio/modules/libdconfsettings.so: undefined symbol: g_hash_table_get_keys_as_array
Failed to load module: /nix/store/w404s6jvsybzc42xmximnadswyr6km8c-dconf-0.40.0-lib/lib/gio/modules/libdconfsettings.so
/nix/store/m2czyhv0h4ayrszp1jp9s06s3w9qw61s-glib-networking-2.74.0/lib/gio/modules/libgiognomeproxy.so: undefined symbol: g_task_get_source_tag
Failed to load module: /nix/store/m2czyhv0h4ayrszp1jp9s06s3w9qw61s-glib-networking-2.74.0/lib/gio/modules/libgiognomeproxy.so
/nix/store/m2czyhv0h4ayrszp1jp9s06s3w9qw61s-glib-networking-2.74.0/lib/gio/modules/libgioenvironmentproxy.so: undefined symbol: g_simple_proxy_resolver_new
Failed to load module: /nix/store/m2czyhv0h4ayrszp1jp9s06s3w9qw61s-glib-networking-2.74.0/lib/gio/modules/libgioenvironmentproxy.so
/nix/store/m2czyhv0h4ayrszp1jp9s06s3w9qw61s-glib-networking-2.74.0/lib/gio/modules/libgiolibproxy.so: undefined symbol: g_task_get_source_tag
Failed to load module: /nix/store/m2czyhv0h4ayrszp1jp9s06s3w9qw61s-glib-networking-2.74.0/lib/gio/modules/libgiolibproxy.so
/nix/store/m2czyhv0h4ayrszp1jp9s06s3w9qw61s-glib-networking-2.74.0/lib/gio/modules/libgiognutls.so: undefined symbol: g_byte_array_steal
Failed to load module: /nix/store/m2czyhv0h4ayrszp1jp9s06s3w9qw61s-glib-networking-2.74.0/lib/gio/modules/libgiognutls.so
/nix/store/k5hbdxacamchnff090vywbgvpjfplplf-gvfs-1.50.3/lib/gvfs/libgvfscommon.so: undefined symbol: g_task_set_source_tag
Failed to load module: /nix/store/k5hbdxacamchnff090vywbgvpjfplplf-gvfs-1.50.3/lib/gio/modules/libgioremote-volume-monitor.so
/nix/store/k5hbdxacamchnff090vywbgvpjfplplf-gvfs-1.50.3/lib/gvfs/libgvfscommon.so: undefined symbol: g_task_set_source_tag
Failed to load module: /nix/store/k5hbdxacamchnff090vywbgvpjfplplf-gvfs-1.50.3/lib/gio/modules/libgvfsdbus.so
Proton: Error while copying to "/home/davidak/.local/share/Steam/steamapps/compatdata/1454400/pfx/drive_c/windows/system32/d3d12core.dll": No such file or directory
Proton: Error while copying to "/home/davidak/.local/share/Steam/steamapps/compatdata/1454400/pfx/drive_c/windows/syswow64/d3d12core.dll": No such file or directory
esync: up and running.
wine: RLIMIT_NICE is <= 20, unable to use setpriority safely
ThreadGetProcessExitCode: no such process 417725
ThreadGetProcessExitCode: no such process 417723
ThreadGetProcessExitCode: no such process 417579
ThreadGetProcessExitCode: no such process 417728
MESA-INTEL: warning: Ivy Bridge Vulkan support is incomplete
[2023-06-01 17:22:15.842] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.config/MangoHud/wine-explorer.conf' [ not found ]
[2023-06-01 17:22:15.842] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.local/share/Steam/steamapps/common/Proton 8.0/dist/bin/MangoHud.conf' [ not found ]
[2023-06-01 17:22:15.842] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.config/MangoHud/wine64-preloader.conf' [ not found ]
[2023-06-01 17:22:15.842] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.config/MangoHud/MangoHud.conf' [ not found ]
MESA-INTEL: warning: Ivy Bridge Vulkan support is incomplete
[2023-06-01 17:22:16.358] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.config/MangoHud/wine-explorer.conf' [ not found ]
[2023-06-01 17:22:16.358] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.local/share/Steam/steamapps/common/Proton 8.0/dist/bin/MangoHud.conf' [ not found ]
[2023-06-01 17:22:16.358] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.config/MangoHud/wine64-preloader.conf' [ not found ]
[2023-06-01 17:22:16.358] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.config/MangoHud/MangoHud.conf' [ not found ]
MESA-INTEL: warning: Ivy Bridge Vulkan support is incomplete
[2023-06-01 17:22:16.552] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.config/MangoHud/wine-explorer.conf' [ not found ]
[2023-06-01 17:22:16.552] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.local/share/Steam/steamapps/common/Proton 8.0/dist/bin/MangoHud.conf' [ not found ]
[2023-06-01 17:22:16.553] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.config/MangoHud/wine64-preloader.conf' [ not found ]
[2023-06-01 17:22:16.553] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.config/MangoHud/MangoHud.conf' [ not found ]
MESA-INTEL: warning: Ivy Bridge Vulkan support is incomplete
[2023-06-01 17:22:16.701] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.config/MangoHud/wine-explorer.conf' [ not found ]
[2023-06-01 17:22:16.701] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.local/share/Steam/steamapps/common/Proton 8.0/dist/bin/MangoHud.conf' [ not found ]
[2023-06-01 17:22:16.701] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.config/MangoHud/wine64-preloader.conf' [ not found ]
[2023-06-01 17:22:16.701] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.config/MangoHud/MangoHud.conf' [ not found ]
MESA-INTEL: warning: Ivy Bridge Vulkan support is incomplete
[2023-06-01 17:22:17.115] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.config/MangoHud/wine-tabtip.conf' [ not found ]
[2023-06-01 17:22:17.115] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.local/share/Steam/steamapps/common/Proton 8.0/dist/bin/MangoHud.conf' [ not found ]
[2023-06-01 17:22:17.115] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.config/MangoHud/wine64-preloader.conf' [ not found ]
[2023-06-01 17:22:17.115] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.config/MangoHud/MangoHud.conf' [ not found ]
MESA-INTEL: warning: Ivy Bridge Vulkan support is incomplete
[2023-06-01 17:22:17.169] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.config/MangoHud/wine-steam.conf' [ not found ]
[2023-06-01 17:22:17.169] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.local/share/Steam/steamapps/common/Proton 8.0/dist/bin/MangoHud.conf' [ not found ]
[2023-06-01 17:22:17.169] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.config/MangoHud/wine64-preloader.conf' [ not found ]
[2023-06-01 17:22:17.169] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.config/MangoHud/MangoHud.conf' [ not found ]
MESA-INTEL: warning: Ivy Bridge Vulkan support is incomplete
[2023-06-01 17:22:17.485] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.config/MangoHud/wine-tabtip.conf' [ not found ]
[2023-06-01 17:22:17.485] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.local/share/Steam/steamapps/common/Proton 8.0/dist/bin/MangoHud.conf' [ not found ]
[2023-06-01 17:22:17.485] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.config/MangoHud/wine64-preloader.conf' [ not found ]
[2023-06-01 17:22:17.486] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.config/MangoHud/MangoHud.conf' [ not found ]
MESA-INTEL: warning: Ivy Bridge Vulkan support is incomplete
[2023-06-01 17:22:17.549] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.config/MangoHud/wine-steam.conf' [ not found ]
[2023-06-01 17:22:17.549] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.local/share/Steam/steamapps/common/Proton 8.0/dist/bin/MangoHud.conf' [ not found ]
[2023-06-01 17:22:17.549] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.config/MangoHud/wine64-preloader.conf' [ not found ]
[2023-06-01 17:22:17.549] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.config/MangoHud/MangoHud.conf' [ not found ]
MESA-INTEL: warning: Ivy Bridge Vulkan support is incomplete
[2023-06-01 17:22:17.766] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.config/MangoHud/wine-tabtip.conf' [ not found ]
[2023-06-01 17:22:17.766] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.local/share/Steam/steamapps/common/Proton 8.0/dist/bin/MangoHud.conf' [ not found ]
[2023-06-01 17:22:17.766] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.config/MangoHud/wine64-preloader.conf' [ not found ]
[2023-06-01 17:22:17.766] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.config/MangoHud/MangoHud.conf' [ not found ]
MESA-INTEL: warning: Ivy Bridge Vulkan support is incomplete
[2023-06-01 17:22:17.894] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.config/MangoHud/wine-tabtip.conf' [ not found ]
[2023-06-01 17:22:17.894] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.local/share/Steam/steamapps/common/Proton 8.0/dist/bin/MangoHud.conf' [ not found ]
[2023-06-01 17:22:17.894] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.config/MangoHud/wine64-preloader.conf' [ not found ]
[2023-06-01 17:22:17.894] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.config/MangoHud/MangoHud.conf' [ not found ]
MESA-INTEL: warning: Ivy Bridge Vulkan support is incomplete
[2023-06-01 17:22:18.023] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.config/MangoHud/wine-steam.conf' [ not found ]
[2023-06-01 17:22:18.024] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.local/share/Steam/steamapps/common/Proton 8.0/dist/bin/MangoHud.conf' [ not found ]
[2023-06-01 17:22:18.024] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.config/MangoHud/wine64-preloader.conf' [ not found ]
[2023-06-01 17:22:18.024] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.config/MangoHud/MangoHud.conf' [ not found ]
Game process updated : AppID 1454400 "/home/davidak/.local/share/Steam/ubuntu12_32/reaper SteamLaunch AppId=1454400 -- /home/davidak/.local/share/Steam/ubuntu12_32/steam-launch-wrapper -- '/home/davidak/.local/share/Steam/steamapps/common/SteamLinuxRuntime_sniper'/_v2-entry-point --verb=waitforexitandrun -- '/home/davidak/.local/share/Steam/steamapps/common/Proton 8.0'/proton waitforexitandrun  '/home/davidak/.local/share/Steam/steamapps/common/Cookie Clicker/Cookie Clicker.exe' --in-process-gpu --process-start-args "-disable-features=HardwareMediaKeyHandling"", ProcID 417724, IP 0.0.0.0:0
MESA-INTEL: warning: Ivy Bridge Vulkan support is incomplete
Setting breakpad minidump AppID = 1454400
Steam_SetMinidumpSteamID:  Caching Steam ID:  76561197986955962 [API loaded no]
[2023-06-01 17:22:18.186] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.config/MangoHud/wine-steam.conf' [ not found ]
[2023-06-01 17:22:18.186] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.local/share/Steam/steamapps/common/Proton 8.0/dist/bin/MangoHud.conf' [ not found ]
[2023-06-01 17:22:18.186] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.config/MangoHud/wine64-preloader.conf' [ not found ]
[2023-06-01 17:22:18.186] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.config/MangoHud/MangoHud.conf' [ not found ]
MESA-INTEL: warning: Ivy Bridge Vulkan support is incomplete
[2023-06-01 17:22:20.831] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.config/MangoHud/wine-Cookie Clicker.conf' [ not found ]
[2023-06-01 17:22:20.831] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.local/share/Steam/steamapps/common/Proton 8.0/dist/bin/MangoHud.conf' [ not found ]
[2023-06-01 17:22:20.831] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.config/MangoHud/wine64-preloader.conf' [ not found ]
[2023-06-01 17:22:20.831] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.config/MangoHud/MangoHud.conf' [ not found ]
MESA-INTEL: warning: Ivy Bridge Vulkan support is incomplete
[2023-06-01 17:22:20.988] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.config/MangoHud/wine-Cookie Clicker.conf' [ not found ]
[2023-06-01 17:22:20.988] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.local/share/Steam/steamapps/common/Proton 8.0/dist/bin/MangoHud.conf' [ not found ]
[2023-06-01 17:22:20.988] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.config/MangoHud/wine64-preloader.conf' [ not found ]
[2023-06-01 17:22:20.988] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.config/MangoHud/MangoHud.conf' [ not found ]

MESA-INTEL: warning: Ivy Bridge Vulkan support is incomplete
[2023-06-01 17:22:21.267] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.config/MangoHud/wine-Cookie Clicker.conf' [ not found ]
[2023-06-01 17:22:21.269] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.local/share/Steam/steamapps/common/Proton 8.0/dist/bin/MangoHud.conf' [ not found ]
[2023-06-01 17:22:21.269] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.config/MangoHud/wine64-preloader.conf' [ not found ]
[2023-06-01 17:22:21.269] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.config/MangoHud/MangoHud.conf' [ not found ]
MESA-INTEL: warning: Ivy Bridge Vulkan support is incomplete
[2023-06-01 17:22:21.401] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.config/MangoHud/wine-Cookie Clicker.conf' [ not found ]
[2023-06-01 17:22:21.401] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.local/share/Steam/steamapps/common/Proton 8.0/dist/bin/MangoHud.conf' [ not found ]
[2023-06-01 17:22:21.401] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.config/MangoHud/wine64-preloader.conf' [ not found ]
[2023-06-01 17:22:21.401] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.config/MangoHud/MangoHud.conf' [ not found ]
MESA-INTEL: warning: Ivy Bridge Vulkan support is incomplete
[2023-06-01 17:22:22.045] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.config/MangoHud/wine-Cookie Clicker.conf' [ not found ]
[2023-06-01 17:22:22.045] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.local/share/Steam/steamapps/common/Proton 8.0/dist/bin/MangoHud.conf' [ not found ]
[2023-06-01 17:22:22.045] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.config/MangoHud/wine64-preloader.conf' [ not found ]
[2023-06-01 17:22:22.045] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.config/MangoHud/MangoHud.conf' [ not found ]
MESA-INTEL: warning: Ivy Bridge Vulkan support is incomplete
[2023-06-01 17:22:22.389] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.config/MangoHud/wine-Cookie Clicker.conf' [ not found ]
[2023-06-01 17:22:22.389] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.local/share/Steam/steamapps/common/Proton 8.0/dist/bin/MangoHud.conf' [ not found ]
[2023-06-01 17:22:22.389] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.config/MangoHud/wine64-preloader.conf' [ not found ]
[2023-06-01 17:22:22.390] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.config/MangoHud/MangoHud.conf' [ not found ]
Fossilize INFO: Overriding serialization path: "/home/davidak/.local/share/Steam/steamapps/shadercache/1454400/fozpipelinesv6/steamapprun_pipeline_cache".
[2023-06-01 17:22:23.120] [MANGOHUD] [error] [loader_nvml.cpp:42] Failed to open 64bit libnvidia-ml.so.1: libnvidia-ml.so.1: cannot open shared object file: No such file or directory
[2023-06-01 17:22:23.121] [MANGOHUD] [error] [nvml.cpp:43] Failed to load NVML
[2023-06-01 17:22:23.129] [MANGOHUD] [error] [nvctrl.cpp:53] XNVCtrl didn't find the correct display
[2023-06-01 17:22:23.130] [MANGOHUD] [error] [file_utils.cpp:43] Error opening directory '/sys/class/drm/card0-HDMI-A-1/device/hwmon/': No such file or directory
[2023-06-01 17:22:23.142] [MANGOHUD] [error] [file_utils.cpp:43] Error opening directory '/sys/class/drm/card0-VGA-1/device/hwmon/': No such file or directory
[2023-06-01 17:22:23.143] [MANGOHUD] [error] [file_utils.cpp:43] Error opening directory '/sys/class/drm/card0-DP-2/device/hwmon/': No such file or directory
[2023-06-01 17:22:23.145] [MANGOHUD] [error] [file_utils.cpp:43] Error opening directory '/sys/class/drm/card0-HDMI-A-2/device/hwmon/': No such file or directory
[2023-06-01 17:22:23.145] [MANGOHUD] [error] [file_utils.cpp:43] Error opening directory '/sys/class/drm/card0-DP-3/device/hwmon/': No such file or directory
[2023-06-01 17:22:23.145] [MANGOHUD] [error] [file_utils.cpp:43] Error opening directory '/sys/class/drm/card0-LVDS-1/device/hwmon/': No such file or directory
[2023-06-01 17:22:23.145] [MANGOHUD] [error] [file_utils.cpp:43] Error opening directory '/sys/class/drm/card0-HDMI-A-3/device/hwmon/': No such file or directory
[2023-06-01 17:22:23.145] [MANGOHUD] [error] [file_utils.cpp:43] Error opening directory '/sys/class/drm/card0-DP-1/device/hwmon/': No such file or directory
[2023-06-01 17:22:23.145] [MANGOHUD] [info] [overlay.cpp:768] Uploading is disabled (permit_upload = 0)
Fossilize WARN: Sampler handle 0x00007f7f207f43b0 is not registered.
It has either not been recorded, or it failed to be recorded earlier (which is expected if application uses an extension that is not recognized by Fossilize).
Fossilize WARN: Descriptor set layout handle 0x00007f7f20004d80 is not registered.
It has either not been recorded, or it failed to be recorded earlier (which is expected if application uses an extension that is not recognized by Fossilize).
Fossilize WARN: Pipeline layout handle 0x00007f7f207f4470 is not registered.
It has either not been recorded, or it failed to be recorded earlier (which is expected if application uses an extension that is not recognized by Fossilize).
MESA-INTEL: warning: Ivy Bridge Vulkan support is incomplete
MESA-INTEL: warning: Ivy Bridge Vulkan support is incomplete
[2023-06-01 17:22:26.168] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.config/MangoHud/wine-Cookie Clicker.conf' [ not found ]
[2023-06-01 17:22:26.168] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.local/share/Steam/steamapps/common/Proton 8.0/dist/bin/MangoHud.conf' [ not found ]
[2023-06-01 17:22:26.168] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.config/MangoHud/wine-Cookie Clicker.conf' [ not found ]
[2023-06-01 17:22:26.168] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.local/share/Steam/steamapps/common/Proton 8.0/dist/bin/MangoHud.conf' [ not found ]
[2023-06-01 17:22:26.168] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.config/MangoHud/wine64-preloader.conf' [ not found ]
[2023-06-01 17:22:26.168] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.config/MangoHud/MangoHud.conf' [ not found ]
[2023-06-01 17:22:26.168] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.config/MangoHud/wine64-preloader.conf' [ not found ]
[2023-06-01 17:22:26.169] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.config/MangoHud/MangoHud.conf' [ not found ]
Fossilize WARN: Sampler handle 0x00007f7f207e8f90 is not registered.
It has either not been recorded, or it failed to be recorded earlier (which is expected if application uses an extension that is not recognized by Fossilize).
Fossilize WARN: Descriptor set layout handle 0x00007f7f200a7fd0 is not registered.
It has either not been recorded, or it failed to be recorded earlier (which is expected if application uses an extension that is not recognized by Fossilize).
Fossilize WARN: Pipeline layout handle 0x00007f7f207f4470 is not registered.
It has either not been recorded, or it failed to be recorded earlier (which is expected if application uses an extension that is not recognized by Fossilize).
Fossilize WARN: Sampler handle 0x00007f7f20816ca0 is not registered.
It has either not been recorded, or it failed to be recorded earlier (which is expected if application uses an extension that is not recognized by Fossilize).
Fossilize WARN: Descriptor set layout handle 0x00007f7f200a7fd0 is not registered.
It has either not been recorded, or it failed to be recorded earlier (which is expected if application uses an extension that is not recognized by Fossilize).
Fossilize WARN: Pipeline layout handle 0x00007f7f207f4470 is not registered.
It has either not been recorded, or it failed to be recorded earlier (which is expected if application uses an extension that is not recognized by Fossilize).
MESA-INTEL: warning: Ivy Bridge Vulkan support is incomplete
[2023-06-01 17:22:28.537] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.config/MangoHud/wine-Cookie Clicker.conf' [ not found ]
[2023-06-01 17:22:28.537] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.local/share/Steam/steamapps/common/Proton 8.0/dist/bin/MangoHud.conf' [ not found ]
[2023-06-01 17:22:28.537] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.config/MangoHud/wine64-preloader.conf' [ not found ]
[2023-06-01 17:22:28.537] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.config/MangoHud/MangoHud.conf' [ not found ]
MESA-INTEL: warning: Ivy Bridge Vulkan support is incomplete
[2023-06-01 17:22:28.557] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.config/MangoHud/wine-Cookie Clicker.conf' [ not found ]
[2023-06-01 17:22:28.557] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.local/share/Steam/steamapps/common/Proton 8.0/dist/bin/MangoHud.conf' [ not found ]
[2023-06-01 17:22:28.558] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.config/MangoHud/wine64-preloader.conf' [ not found ]
[2023-06-01 17:22:28.558] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.config/MangoHud/MangoHud.conf' [ not found ]
Fossilize WARN: Sampler handle 0x00007f7f20816ca0 is not registered.
It has either not been recorded, or it failed to be recorded earlier (which is expected if application uses an extension that is not recognized by Fossilize).
Fossilize WARN: Descriptor set layout handle 0x00007f7f200a7fd0 is not registered.
It has either not been recorded, or it failed to be recorded earlier (which is expected if application uses an extension that is not recognized by Fossilize).
Fossilize WARN: Pipeline layout handle 0x00007f7f207f4470 is not registered.
It has either not been recorded, or it failed to be recorded earlier (which is expected if application uses an extension that is not recognized by Fossilize).
Installing breakpad exception handler for appid(gameoverlayui)/version(20230530204020)/tid(418306)
Installing breakpad exception handler for appid(gameoverlayui)/version(1.0)/tid(418306)
Installing breakpad exception handler for appid(gameoverlayui)/version(1.0)/tid(418338)
Game process updated : AppID 1454400 "/home/davidak/.local/share/Steam/ubuntu12_32/reaper SteamLaunch AppId=1454400 -- /home/davidak/.local/share/Steam/ubuntu12_32/steam-launch-wrapper -- '/home/davidak/.local/share/Steam/steamapps/common/SteamLinuxRuntime_sniper'/_v2-entry-point --verb=waitforexitandrun -- '/home/davidak/.local/share/Steam/steamapps/common/Proton 8.0'/proton waitforexitandrun  '/home/davidak/.local/share/Steam/steamapps/common/Cookie Clicker/Cookie Clicker.exe' --in-process-gpu --process-start-args "-disable-features=HardwareMediaKeyHandling"", ProcID 418035, IP 0.0.0.0:0
Setting breakpad minidump AppID = 1454400
SteamInternal_SetMinidumpSteamID:  Caching Steam ID:  76561197986955962 [API loaded no]
Installing breakpad exception handler for appid(gameoverlayui)/version(1.0)/tid(418355)
Synchronizing mods...
Fossilize WARN: Sampler handle 0x00007f7f208870c0 is not registered.
It has either not been recorded, or it failed to be recorded earlier (which is expected if application uses an extension that is not recognized by Fossilize).
Fossilize WARN: Descriptor set layout handle 0x00007f7f200a7fd0 is not registered.
It has either not been recorded, or it failed to be recorded earlier (which is expected if application uses an extension that is not recognized by Fossilize).
Fossilize WARN: Pipeline layout handle 0x00007f7f207f4470 is not registered.
It has either not been recorded, or it failed to be recorded earlier (which is expected if application uses an extension that is not recognized by Fossilize).
Synchronized!
MESA-INTEL: warning: Ivy Bridge Vulkan support is incomplete
[2023-06-01 17:22:39.685] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.config/MangoHud/wine-Cookie Clicker.conf' [ not found ]
[2023-06-01 17:22:39.686] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.local/share/Steam/steamapps/common/Proton 8.0/dist/bin/MangoHud.conf' [ not found ]
[2023-06-01 17:22:39.686] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.config/MangoHud/wine64-preloader.conf' [ not found ]
[2023-06-01 17:22:39.686] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.config/MangoHud/MangoHud.conf' [ not found ]
MESA-INTEL: warning: Ivy Bridge Vulkan support is incomplete
[2023-06-01 17:22:40.879] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.config/MangoHud/wine-Cookie Clicker.conf' [ not found ]
[2023-06-01 17:22:40.879] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.local/share/Steam/steamapps/common/Proton 8.0/dist/bin/MangoHud.conf' [ not found ]
[2023-06-01 17:22:40.879] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.config/MangoHud/wine64-preloader.conf' [ not found ]
[2023-06-01 17:22:40.879] [MANGOHUD] [info] [config.cpp:118] skipping config: '/home/davidak/.config/MangoHud/MangoHud.conf' [ not found ]
Fossilize WARN: Sampler handle 0x00007f7f207f9fa0 is not registered.
It has either not been recorded, or it failed to be recorded earlier (which is expected if application uses an extension that is not recognized by Fossilize).
Fossilize WARN: Descriptor set layout handle 0x00007f7f20004d80 is not registered.
It has either not been recorded, or it failed to be recorded earlier (which is expected if application uses an extension that is not recognized by Fossilize).
Fossilize WARN: Pipeline layout handle 0x00007f7f207f4470 is not registered.
It has either not been recorded, or it failed to be recorded earlier (which is expected if application uses an extension that is not recognized by Fossilize).
Fossilize WARN: Sampler handle 0x00007f7f2084ac70 is not registered.
It has either not been recorded, or it failed to be recorded earlier (which is expected if application uses an extension that is not recognized by Fossilize).
Fossilize WARN: Descriptor set layout handle 0x00007f7f20004d80 is not registered.
It has either not been recorded, or it failed to be recorded earlier (which is expected if application uses an extension that is not recognized by Fossilize).
Fossilize WARN: Pipeline layout handle 0x00007f7f207f4470 is not registered.
It has either not been recorded, or it failed to be recorded earlier (which is expected if application uses an extension that is not recognized by Fossilize).
```
Exit Game:
```
ThreadGetProcessExitCode: no such process 418379
ThreadGetProcessExitCode: no such process 418197
ThreadGetProcessExitCode: no such process 417769
ThreadGetProcessExitCode: no such process 417858
ThreadGetProcessExitCode: no such process 417763
ThreadGetProcessExitCode: no such process 417755
ThreadGetProcessExitCode: no such process 417733
ThreadGetProcessExitCode: no such process 417730
ThreadGetProcessExitCode: no such process 417724
ThreadGetProcessExitCode: no such process 417721
pid 417726 != 417725, skipping destruction (fork without exec?)
Game process removed: AppID 1454400 "/home/davidak/.local/share/Steam/ubuntu12_32/reaper SteamLaunch AppId=1454400 -- /home/davidak/.local/share/Steam/ubuntu12_32/steam-launch-wrapper -- '/home/davidak/.local/share/Steam/steamapps/common/SteamLinuxRuntime_sniper'/_v2-entry-point --verb=waitforexitandrun -- '/home/davidak/.local/share/Steam/steamapps/common/Proton 8.0'/proton waitforexitandrun  '/home/davidak/.local/share/Steam/steamapps/common/Cookie Clicker/Cookie Clicker.exe' --in-process-gpu --process-start-args "-disable-features=HardwareMediaKeyHandling"", ProcID 418035 
ThreadGetProcessExitCode: no such process 418035
ThreadGetProcessExitCode: no such process 417743
ThreadGetProcessExitCode: no such process 417578
Game 1454400 created interface STEAMREMOTESTORAGE_INTERFACE_VERSION014 / 
Game 1454400 created interface STEAMUGC_INTERFACE_VERSION014 / 
Game 1454400 created interface STEAMUSERSTATS_INTERFACE_VERSION012 / 
Game 1454400 created interface SteamController008 / 
Game 1454400 created interface SteamFriends017 / 
Game 1454400 created interface SteamInput002 / 
Game 1454400 created interface SteamUser021 / 
Game 1454400 created interface SteamUser021 / User
Game 1454400 created interface SteamUtils010 / 
Game 1454400 method call count for IClientUGC::GetSerializedQueryUGCResponse : 1
Game 1454400 method call count for IClientUGC::SendQueryUGCRequest : 1
Game 1454400 method call count for IClientUGC::CreateQueryUserUGCRequest : 1
Game 1454400 method call count for IClientRemoteStorage::IsCloudEnabledForAccount : 5
Game 1454400 method call count for IClientRemoteStorage::GetQuota : 2
Game 1454400 method call count for IClientRemoteStorage::FileExists : 2
Game 1454400 method call count for IClientRemoteStorage::GetFileSize : 2
Game 1454400 method call count for IClientRemoteStorage::FileRead : 2
Game 1454400 method call count for IClientRemoteStorage::FileWrite : 1
Game 1454400 method call count for IClientUserStats::GetNumberOfCurrentPlayers : 1
Game 1454400 method call count for IClientUserStats::SetAchievement : 27
Game 1454400 method call count for IClientUserStats::StoreStats : 27
Game 1454400 method call count for IClientUserStats::RequestCurrentStats : 1
Game 1454400 method call count for IClientUserStats::GetAchievementName : 637
Game 1454400 method call count for IClientUserStats::GetNumAchievements : 1
Game 1454400 method call count for IClientUtils::RecordSteamInterfaceCreation : 11
Game 1454400 method call count for IClientUtils::GetAPICallResult : 2
Game 1454400 method call count for IClientUtils::GetAppID : 14
Game 1454400 method call count for IClientFriends::SetRichPresence : 1
Game 1454400 method call count for IClientUser::GetSteamID : 2
Uploaded AppInterfaceStats to Steam

(process:418306): GLib-GObject-CRITICAL **: 17:23:10.303: g_object_unref: assertion 'G_IS_OBJECT (object)' failed
[2023-06-01 17:23:13] Background update loop checking for update. . .
[2023-06-01 17:23:13] Suche nach verfügbaren Updates …
[2023-06-01 17:23:13] Downloading manifest: https://client-update.akamai.steamstatic.com/steam_client_ubuntu12
[2023-06-01 17:23:13] Manifest download: send request
Installing breakpad exception handler for appid(steam)/version(1685488080)/tid(418526)
[2023-06-01 17:23:13] Manifest download: waiting for download to finish
[2023-06-01 17:23:14] Manifest download: finished
[2023-06-01 17:23:14] Download skipped: /steam_client_ubuntu12 version 1685488080, installed version 1685488080, existing pending version 0
[2023-06-01 17:23:14] Nothing to do
```
I add more details when i notice them.

### Notify maintainers

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.109, NixOS, 22.11 (Raccoon), 22.11.4021.54495a4eafe`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(davidak): `""`
 - channels(root): `"home-manager-22.11.tar.gz, nixos-22.11, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/235405
