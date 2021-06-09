From: "Riey" <Riey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't run Civ6 on Steam
Date: Wed, 09 Jun 2021 17:46:30 +0000
Message-ID: <126389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126389
X-GitHub-Login: Riey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When I press PLAY button game doesn't start and print this log
```
ameAction [AppID 289070, ActionID 5] : LaunchApp changed task to SiteLicenseSeatCheckout with ""
GameAction [AppID 289070, ActionID 5] : LaunchApp changed task to CreatingProcess with ""
GameAction [AppID 289070, ActionID 5] : LaunchApp waiting for user response to CreatingProcess ""
GameAction [AppID 289070, ActionID 5] : LaunchApp continues with user response "CreatingProcess"
/bin/sh\0-c\0/home/riey/.local/share/Steam/ubuntu12_32/../ubuntu12_32/reaper SteamLaunch AppId=289070 -- '/home/riey/.local/share/Steam/steamapps/common/Sid Meier'\''s Civilization VI/./Civ6'\0
Game update: AppID 289070 "", ProcID 19700, IP 0.0.0.0:0
ERROR: ld.so: object '/home/riey/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
ERROR: ld.so: object '/home/riey/.local/share/Steam/ubuntu12_64/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS64): ignored.
ERROR: ld.so: object '/home/riey/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
ERROR: ld.so: object '/home/riey/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
Starting app 289070
>>> Adding process 19700 for game ID 289070
GameAction [AppID 289070, ActionID 5] : LaunchApp changed task to WaitingGameWindow with ""
./GameGuide/Civ6: symbol lookup error: /lib64/libfontconfig.so.1: undefined symbol: FT_Done_MM_Var
GameAction [AppID 289070, ActionID 5] : LaunchApp changed task to Completed with ""
>>> Adding process 19701 for game ID 289070
Game removed: AppID 289070 "", ProcID 19700
Uploaded AppInterfaceStats to Steam
Exiting app 289070
No cached sticky mapping in ActivateActionSet.
```
**To Reproduce**
Steps to reproduce the behavior:
1. Start steam
2. Run Civilization VI

**Expected behavior**
Game start

**Screenshots**

**Additional context**

**Notify maintainers**

@hrdinka
@abbradar

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.42, NixOS, 21.11.20210609.c86cd65 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210601_5985b8b`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: steam-runtime
# a list of nixos modules affected by the problem
module: steam
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/126389
