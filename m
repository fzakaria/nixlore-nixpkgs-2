From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Dota 2 no longer works on NixOS after nemestice update
Date: Thu, 24 Jun 2021 15:52:21 +0000
Message-ID: <128021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128021
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
After launching dota 2, the logo pops up, but game hangs after: see https://github.com/ValveSoftware/Dota-2/issues/1950 for another user of NixOS with same problem @Jwsonic
```
GameAction [AppID 570, ActionID 1] : LaunchApp continues with user response "CreatingProcess"
/bin/sh\0-c\0/home/dan/.local/share/Steam/ubuntu12_32/../ubuntu12_32/reaper SteamLaunch AppId=570 -- '/mnt/henning/SteamLibrary/steamapps/common/dota 2 beta/game/dota.sh' +engine_experimental_drop_frame_ticks 1 +@panorama_min_comp_layer_dimension 0 -prewarm_panorama -vulkan_disable_steam_shader_cache  -vulkan -map dota\0
Game update: AppID 570 "", ProcID 654674, IP 0.0.0.0:0
ERROR: ld.so: object '/home/dan/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
ERROR: ld.so: object '/home/dan/.local/share/Steam/ubuntu12_64/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS64): ignored.
ERROR: ld.so: object '/home/dan/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
pid 654676 != 654675, skipping destruction (fork without exec?)
ERROR: ld.so: object '/home/dan/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
Starting app 570
>>> Adding process 654674 for game ID 570
GameAction [AppID 570, ActionID 1] : LaunchApp changed task to WaitingGameWindow with ""
ERROR: ld.so: object '/home/dan/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
GameAction [AppID 570, ActionID 1] : LaunchApp changed task to Completed with ""
ERROR: ld.so: object '/home/dan/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
>>> Adding process 654675 for game ID 570
>>> Adding process 654677 for game ID 570
ERROR: ld.so: object '/home/dan/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
>>> Adding process 654678 for game ID 570
>>> Adding process 654679 for game ID 570
Installing breakpad exception handler for appid(steam)/version(1623193086)
Using breakpad crash handler
[S_API] SteamAPI_Init(): Loaded '/home/dan/.local/share/Steam/linux64/steamclient.so' OK.
Game update: AppID 570 "", ProcID 654678, IP 0.0.0.0:0
RecordSteamInterfaceCreation (PID 654678): SteamUtils010 / 
Setting breakpad minidump AppID = 570
Forcing breakpad minidump interfaces to load
Looking up breakpad interfaces from steamclient
Calling BreakpadMiniDumpSystemInit
Looking up breakpad interfaces from steamclient
Calling BreakpadMiniDumpSystemInit
RecordSteamInterfaceCreation (PID 654678): SteamUser021 / User
SteamInternal_SetMinidumpSteamID:  Caching Steam ID:  76561198053885117 [API loaded yes]
SteamInternal_SetMinidumpSteamID:  Setting Steam ID:  76561198053885117
RecordSteamInterfaceCreation (PID 654678): SteamUtils010 / 
RecordSteamInterfaceCreation (PID 654678): SteamUser021 / 
Setting breakpad minidump AppID = 373300
RecordSteamInterfaceCreation (PID 654678): SteamFriends017 / 
RecordSteamInterfaceCreation (PID 654678): SteamMatchMaking009 / 
RecordSteamInterfaceCreation (PID 654678): SteamMatchGameSearch001 / 
RecordSteamInterfaceCreation (PID 654678): SteamMatchMakingServers002 / 
RecordSteamInterfaceCreation (PID 654678): STEAMUSERSTATS_INTERFACE_VERSION012 / 
RecordSteamInterfaceCreation (PID 654678): STEAMAPPS_INTERFACE_VERSION008 / 
RecordSteamInterfaceCreation (PID 654678): SteamNetworking006 / 
RecordSteamInterfaceCreation (PID 654678): STEAMREMOTESTORAGE_INTERFACE_VERSION014 / 
RecordSteamInterfaceCreation (PID 654678): STEAMSCREENSHOTS_INTERFACE_VERSION003 / 
RecordSteamInterfaceCreation (PID 654678): STEAMHTTP_INTERFACE_VERSION003 / 
RecordSteamInterfaceCreation (PID 654678): SteamController007 / 
RecordSteamInterfaceCreation (PID 654678): STEAMUGC_INTERFACE_VERSION014 / 
RecordSteamInterfaceCreation (PID 654678): STEAMAPPLIST_INTERFACE_VERSION001 / 
RecordSteamInterfaceCreation (PID 654678): STEAMMUSIC_INTERFACE_VERSION001 / 
RecordSteamInterfaceCreation (PID 654678): STEAMMUSICREMOTE_INTERFACE_VERSION001 / 
RecordSteamInterfaceCreation (PID 654678): STEAMHTMLSURFACE_INTERFACE_VERSION_005 / 
RecordSteamInterfaceCreation (PID 654678): STEAMINVENTORY_INTERFACE_V003 / 
RecordSteamInterfaceCreation (PID 654678): STEAMVIDEO_INTERFACE_V002 / 
RecordSteamInterfaceCreation (PID 654678): STEAMPARENTALSETTINGS_INTERFACE_VERSION001 / 
RecordSteamInterfaceCreation (PID 654678): SteamInput001 / 
Attempting to create OpenGL context: v3.3 (Core profile)...success. Checking entry points...success.
WARNING: radv is not a conformant vulkan implementation, testing use only.
Fossilize INFO: Overriding serialization path: "/mnt/henning/SteamLibrary/steamapps/shadercache/570/fozpipelinesv5/steamapprun_pipeline_cache".
Fontconfig warning: "/mnt/henning/SteamLibrary/steamapps/common/dota 2 beta/game/core/panorama/fonts/conf.d/41-repl-os-win.conf", line 148: Having multiple values in <test> isn't supported and may not work as expected
Fontconfig warning: "/mnt/henning/SteamLibrary/steamapps/common/dota 2 beta/game/core/panorama/fonts/conf.d/41-repl-os-win.conf", line 160: Having multiple values in <test> isn't supported and may not work as expected
RecordSteamInterfaceCreation (PID 654678): SteamUser021 / 
RecordSteamInterfaceCreation (PID 654678): SteamFriends017 / 
RecordSteamInterfaceCreation (PID 654678): SteamUtils010 / 
RecordSteamInterfaceCreation (PID 654678): SteamMatchMaking009 / 
RecordSteamInterfaceCreation (PID 654678): SteamMatchGameSearch001 / 
RecordSteamInterfaceCreation (PID 654678): SteamMatchMakingServers002 / 
RecordSteamInterfaceCreation (PID 654678): STEAMUSERSTATS_INTERFACE_VERSION012 / 
RecordSteamInterfaceCreation (PID 654678): STEAMAPPS_INTERFACE_VERSION008 / 
RecordSteamInterfaceCreation (PID 654678): SteamNetworking006 / 
RecordSteamInterfaceCreation (PID 654678): STEAMREMOTESTORAGE_INTERFACE_VERSION014 / 
RecordSteamInterfaceCreation (PID 654678): STEAMSCREENSHOTS_INTERFACE_VERSION003 / 
RecordSteamInterfaceCreation (PID 654678): STEAMHTTP_INTERFACE_VERSION003 / 
RecordSteamInterfaceCreation (PID 654678): SteamController007 / 
RecordSteamInterfaceCreation (PID 654678): STEAMUGC_INTERFACE_VERSION014 / 
RecordSteamInterfaceCreation (PID 654678): STEAMAPPLIST_INTERFACE_VERSION001 / 
RecordSteamInterfaceCreation (PID 654678): STEAMMUSIC_INTERFACE_VERSION001 / 
RecordSteamInterfaceCreation (PID 654678): STEAMMUSICREMOTE_INTERFACE_VERSION001 / 
RecordSteamInterfaceCreation (PID 654678): STEAMHTMLSURFACE_INTERFACE_VERSION_005 / 
RecordSteamInterfaceCreation (PID 654678): STEAMINVENTORY_INTERFACE_V003 / 
RecordSteamInterfaceCreation (PID 654678): STEAMVIDEO_INTERFACE_V002 / 
RecordSteamInterfaceCreation (PID 654678): STEAMPARENTALSETTINGS_INTERFACE_VERSION001 / 
RecordSteamInterfaceCreation (PID 654678): SteamInput001 / 
RecordSteamInterfaceCreation (PID 654678): SteamUtils009 / Utils
RecordSteamInterfaceCreation (PID 654678): SteamNetworkingSocketsSerialized004 / 
RecordSteamInterfaceCreation (PID 654678): SteamUser020 / User
RecordSteamInterfaceCreation (PID 654678): STEAMHTTP_INTERFACE_VERSION003 / HTTP
RecordSteamInterfaceCreation (PID 654678): SteamUser021 / 
RecordSteamInterfaceCreation (PID 654678): SteamFriends017 / 
RecordSteamInterfaceCreation (PID 654678): SteamUtils010 / 
RecordSteamInterfaceCreation (PID 654678): SteamMatchMaking009 / 
RecordSteamInterfaceCreation (PID 654678): SteamMatchGameSearch001 / 
RecordSteamInterfaceCreation (PID 654678): SteamMatchMakingServers002 / 
RecordSteamInterfaceCreation (PID 654678): STEAMUSERSTATS_INTERFACE_VERSION012 / 
RecordSteamInterfaceCreation (PID 654678): STEAMAPPS_INTERFACE_VERSION008 / 
RecordSteamInterfaceCreation (PID 654678): SteamNetworking006 / 
RecordSteamInterfaceCreation (PID 654678): STEAMREMOTESTORAGE_INTERFACE_VERSION014 / 
RecordSteamInterfaceCreation (PID 654678): STEAMSCREENSHOTS_INTERFACE_VERSION003 / 
RecordSteamInterfaceCreation (PID 654678): STEAMHTTP_INTERFACE_VERSION003 / 
RecordSteamInterfaceCreation (PID 654678): SteamController007 / 
RecordSteamInterfaceCreation (PID 654678): STEAMUGC_INTERFACE_VERSION014 / 
RecordSteamInterfaceCreation (PID 654678): STEAMAPPLIST_INTERFACE_VERSION001 / 
RecordSteamInterfaceCreation (PID 654678): STEAMMUSIC_INTERFACE_VERSION001 / 
RecordSteamInterfaceCreation (PID 654678): STEAMMUSICREMOTE_INTERFACE_VERSION001 / 
RecordSteamInterfaceCreation (PID 654678): STEAMHTMLSURFACE_INTERFACE_VERSION_005 / 
RecordSteamInterfaceCreation (PID 654678): STEAMINVENTORY_INTERFACE_V003 / 
RecordSteamInterfaceCreation (PID 654678): STEAMVIDEO_INTERFACE_V002 / 
RecordSteamInterfaceCreation (PID 654678): STEAMPARENTALSETTINGS_INTERFACE_VERSION001 / 
RecordSteamInterfaceCreation (PID 654678): SteamInput001 / 
 failed to dlopen "/mnt/henning/SteamLibrary/steamapps/common/dota 2 beta/game/bin/linuxsteamrt64/libcairo.so" error=/mnt/henning/SteamLibrary/steamapps/common/dota 2 beta/game/bin/linuxsteamrt64/libcairo.so: cannot open shared object file: No such file or directory
RecordSteamInterfaceCreation (PID 654678): SteamUser021 / 
RecordSteamInterfaceCreation (PID 654678): SteamFriends017 / 
RecordSteamInterfaceCreation (PID 654678): SteamUtils010 / 
RecordSteamInterfaceCreation (PID 654678): SteamMatchMaking009 / 
RecordSteamInterfaceCreation (PID 654678): SteamMatchGameSearch001 / 
RecordSteamInterfaceCreation (PID 654678): SteamMatchMakingServers002 / 
RecordSteamInterfaceCreation (PID 654678): STEAMUSERSTATS_INTERFACE_VERSION012 / 
RecordSteamInterfaceCreation (PID 654678): STEAMAPPS_INTERFACE_VERSION008 / 
RecordSteamInterfaceCreation (PID 654678): SteamNetworking006 / 
RecordSteamInterfaceCreation (PID 654678): STEAMREMOTESTORAGE_INTERFACE_VERSION014 / 
RecordSteamInterfaceCreation (PID 654678): STEAMSCREENSHOTS_INTERFACE_VERSION003 / 
RecordSteamInterfaceCreation (PID 654678): STEAMHTTP_INTERFACE_VERSION003 / 
RecordSteamInterfaceCreation (PID 654678): SteamController007 / 
RecordSteamInterfaceCreation (PID 654678): STEAMUGC_INTERFACE_VERSION014 / 
RecordSteamInterfaceCreation (PID 654678): STEAMAPPLIST_INTERFACE_VERSION001 / 
RecordSteamInterfaceCreation (PID 654678): STEAMMUSIC_INTERFACE_VERSION001 / 
RecordSteamInterfaceCreation (PID 654678): STEAMMUSICREMOTE_INTERFACE_VERSION001 / 
RecordSteamInterfaceCreation (PID 654678): STEAMHTMLSURFACE_INTERFACE_VERSION_005 / 
RecordSteamInterfaceCreation (PID 654678): STEAMINVENTORY_INTERFACE_V003 / 
RecordSteamInterfaceCreation (PID 654678): STEAMVIDEO_INTERFACE_V002 / 
RecordSteamInterfaceCreation (PID 654678): STEAMPARENTALSETTINGS_INTERFACE_VERSION001 / 
RecordSteamInterfaceCreation (PID 654678): SteamInput001 / 
RecordSteamInterfaceCreation (PID 654678): SteamAppDisableUpdate001 / 
RecordSteamInterfaceCreation (PID 654678): SteamGameCoordinator001 / 
RecordSteamInterfaceCreation (PID 654678): SteamUser021 / User
Installing breakpad exception handler for appid(steam)/version(1623193086)
RecordSteamInterfaceCreation (PID 654678): SteamUser021 / 
RecordSteamInterfaceCreation (PID 654678): SteamFriends017 / 
RecordSteamInterfaceCreation (PID 654678): SteamUtils010 / 
RecordSteamInterfaceCreation (PID 654678): SteamMatchMaking009 / 
RecordSteamInterfaceCreation (PID 654678): SteamMatchGameSearch001 / 
RecordSteamInterfaceCreation (PID 654678): SteamMatchMakingServers002 / 
RecordSteamInterfaceCreation (PID 654678): STEAMUSERSTATS_INTERFACE_VERSION012 / 
RecordSteamInterfaceCreation (PID 654678): STEAMAPPS_INTERFACE_VERSION008 / 
RecordSteamInterfaceCreation (PID 654678): SteamNetworking006 / 
RecordSteamInterfaceCreation (PID 654678): STEAMREMOTESTORAGE_INTERFACE_VERSION014 / 
RecordSteamInterfaceCreation (PID 654678): STEAMSCREENSHOTS_INTERFACE_VERSION003 / 
RecordSteamInterfaceCreation (PID 654678): STEAMHTTP_INTERFACE_VERSION003 / 
RecordSteamInterfaceCreation (PID 654678): SteamController007 / 
RecordSteamInterfaceCreation (PID 654678): STEAMUGC_INTERFACE_VERSION014 / 
RecordSteamInterfaceCreation (PID 654678): STEAMAPPLIST_INTERFACE_VERSION001 / 
RecordSteamInterfaceCreation (PID 654678): STEAMMUSIC_INTERFACE_VERSION001 / 
RecordSteamInterfaceCreation (PID 654678): STEAMMUSICREMOTE_INTERFACE_VERSION001 / 
RecordSteamInterfaceCreation (PID 654678): STEAMHTMLSURFACE_INTERFACE_VERSION_005 / 
RecordSteamInterfaceCreation (PID 654678): STEAMINVENTORY_INTERFACE_V003 / 
RecordSteamInterfaceCreation (PID 654678): STEAMVIDEO_INTERFACE_V002 / 
RecordSteamInterfaceCreation (PID 654678): STEAMPARENTALSETTINGS_INTERFACE_VERSION001 / 
RecordSteamInterfaceCreation (PID 654678): SteamInput001 / 
```
**To Reproduce**
Steps to reproduce the behavior:
Install dota 2, launch.

**Notify maintainers**

@jonringer @jagajaga

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.43, NixOS, 21.05.993.93963c27b93 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`
 - channels(dan): `"dan, home-manager-21.05, nixos-unstable-21.11pre297244.d2b489b24ae, nur"`
 - channels(root): `"nixos-21.05.1153.0ccd0d91361"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
 - steam
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/128021
