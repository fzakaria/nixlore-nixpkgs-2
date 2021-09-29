From: "mixedCase" <mixedCase@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam doesn't detect Xbox controllers when already running
Date: Wed, 29 Sep 2021 13:24:47 +0000
Message-ID: <101281.c930172909@nixpkgs.nixlore.dev>
In-Reply-To: <101281@nixpkgs.nixlore.dev>
References: <101281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101281#issuecomment-930172909
X-GitHub-Login: mixedCase
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Artturin Well that is exceptionally weird! Because it's definitely working for me, looks like an unrelated PR fixed it?

This is straight out of my terminal, after starting Steam with no controller, disconnecting and connecting again:

```
Failed to init SteamVR because it isn't installed
ExecCommandLine: "'/home/mixedcase/.local/share/Steam/ubuntu12_32/steam'"
System startup time: 2.24 seconds
BuildCompleteAppOverviewChange: 727
RegisterForAppOverview 1: 16ms
RegisterForAppOverview 2: 16ms
Local Device Found
  type: 045e 02ea
  path: sdl://0
  serial_number:  - 0
  Manufacturer:
  Product:      Xbox One Wireless Controller
  Release:      301
  Interface:    -1

!! Steam controller device opened for index 0.
Steam Controller reserving XInput slot 0
Controller 0 connected, configuring it now...
Installing breakpad exception handler for appid(steam)/version(1631912732)
Controller has an Invalid or missing unit serial number, setting to '45e-2ea-462a818'
Opted-in Controller Mask for AppId 413080: 0
!! Controller 0 attributes:
  Type: 32
  ProductID: 746
  Serial: 45e-2ea-462a818
  Capabilities: 001803ff
  Firmware Version: 0
  Firmware Build Time: 2147483647 (Tue, 19 Jan 2038 03:14:07 GMT)
  Bootloader Build Time: 2147483647 (Tue, 19 Jan 2038 03:14:07 GMT)
Loaded Config for Local Selection Path for App ID 413090, Controller 0: /home/mixedcase/.local/share/Steam/steamapps/workshop/content/241100/1689651975/1007024772344596662_legacy.bin
[413090]Non-Steam Controller Configs Enabled: 1
Loaded Config for Local Selection Path for App ID 413090, Controller 0: /home/mixedcase/.local/share/Steam/steamapps/workshop/content/241100/1557881022/956347096063773104_legacy.bin
Could not load local selection (), local override (/home/mixedcase/.local/share/Steam//controller_config/basicui_gamepad.vdf), or user path (/home/mixedcase/.local/share/Steam/userdata/73574424/config/controller_configs/basicui_gamepad.vdf), checking last resort path: /home/mixedcase/.local/share/Steam//controller_base/basicui_gamepad.vdf
Loaded Config for Last Resort Path for App ID 769, Controller 0: /home/mixedcase/.local/share/Steam//controller_base/basicui_gamepad.vdf
BYieldingQueryAccountsRegisteredToController
Controller device closed after hid_read failure
Controller 0 disconnected
Local Device Found
  type: 045e 02ea
  path: sdl://1
  serial_number:  - 0
  Manufacturer:
  Product:      Xbox One Wireless Controller
  Release:      301
  Interface:    -1

!! Steam controller device opened for index 0.
Steam Controller reserving XInput slot 0
Controller 0 connected, configuring it now...
Controller has an Invalid or missing unit serial number, setting to '45e-2ea-462a818'
!! Controller 0 attributes:
  Type: 32
  ProductID: 746
  Serial: 45e-2ea-462a818
  Capabilities: 001803ff
  Firmware Version: 0
  Firmware Build Time: 2147483647 (Tue, 19 Jan 2038 03:14:07 GMT)
  Bootloader Build Time: 2147483647 (Tue, 19 Jan 2038 03:14:07 GMT)
Loaded Config for Local Selection Path for App ID 413090, Controller 0: /home/mixedcase/.local/share/Steam/steamapps/workshop/content/241100/1689651975/1007024772344596662_legacy.bin
Loaded Config for Local Selection Path for App ID 413090, Controller 0: /home/mixedcase/.local/share/Steam/steamapps/workshop/content/241100/1557881022/956347096063773104_legacy.bin
```
