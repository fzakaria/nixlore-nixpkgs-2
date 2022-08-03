From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ValueError: Namespace Gtk not available - grapejuice 5.2.2 - NixosUnstable
Date: Wed, 03 Aug 2022 12:45:55 +0000
Message-ID: <184583.c1203903585@nixpkgs.nixlore.dev>
In-Reply-To: <184583@nixpkgs.nixlore.dev>
References: <184583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/184583#issuecomment-1203903585
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

check if that Wine home path exists and it contains a bin directory (very weird if it doesn't as I have the same path)

for me after adding gtk3 to buildInputs the program starts successfully 

```
[INFO] grapejuice/root:- Log level was set to 'INFO'
[INFO] grapejuice/root:- The log file is stored at '~/.local/var/log/grapejuice/2022-08-03_15-36-07_grapejuice.log'
[INFO] grapejuice/common_prepare:- Using locale directory /nix/store/wx28ydrw10q2pb0zm8wzk408vg76i6sv-grapejuice-5.2.2/share/locale
[INFO] grapejuice/grapejuice_common.wine.wineprefix_roblox:- Writing flags for RobloxProduct.app to: ~/.local/share/grapejuice/prefixes/player/drive_c/Program Files (x86)/Roblox/Versions/version-9045f70ea522489c/ClientSettings/ClientAppSettings.json
[INFO] grapejuice/grapejuice_common.wine.wineprefix_roblox:- Writing flags for RobloxProduct.app to: ~/.local/share/grapejuice/prefixes/player/drive_c/Program Files (x86)/Roblox/Versions/version-acbc8cfc2b354d72/ClientSettings/ClientAppSettings.json
[INFO] grapejuice/grapejuice_common.wine.wineprefix_core_control:- Using Wine home '/nix/store/3jwkxxn84frh11m2g513z94p6c4rss5a-wine-wow-7.13'
[INFO] grapejuice/grapejuice_common.wine.wineprefix_core_control:- Applying environment: {"WINEDLLOVERRIDES": "dxdiagn=;winemenubuilder.exe=", "WINEPREFIX": "~/.local/share/grapejuice/prefixes/player", "WINEARCH": "win64", "WINEDEBUG": "-all"}
[INFO] grapejuice/grapejuice_common.wine.wineprefix_core_control:- Using Wine home '/nix/store/3jwkxxn84frh11m2g513z94p6c4rss5a-wine-wow-7.13'
```
