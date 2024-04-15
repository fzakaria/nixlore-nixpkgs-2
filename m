From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pugixml: 1.13 -> 1.14
Date: Mon, 15 Apr 2024 19:10:38 +0000
Message-ID: <259438.c2057620883@nixpkgs.nixlore.dev>
In-Reply-To: <259438@nixpkgs.nixlore.dev>
References: <259438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259438#issuecomment-2057620883
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rpcs3 recovered and now cutterPlugins.rz-ghidra fails because of cutter (see hydra).

Result of `nixpkgs-review pr 259438` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- PlistCpp

  1 package failed to build:

- cutterPlugins.rz-ghidra

  59 packages built:

- adriconf
- blender
- blender-hip
- cegui
- cemu
- darktable
- dolphin-emu
- filezilla
- frigate
- gerbera
- gnomeExtensions.x11-gestures
- gnss-sdr
- hikounomizu
- kiwix
- kiwix-tools
- kodi-wayland
- kodiPackages.pvr-iptvsimple
- libgourou
- libkiwix
- libxisf
- mame
- mame-tools (mame-tools.tools ,mame.tools)
- mkvtoolnix
- mkvtoolnix-cli
- mpvScripts.convert
- mspds
- mudlet
- ogre (ogre_14)
- ogre_13
- opendungeons
- openvino
- openvino.python
- organicmaps
- osl
- pantheon.elementary-greeter
- pantheon.switchboard-plug-mouse-touchpad
- pantheon.switchboard-with-plugs
- pantheon.touchegg
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-with-indicators
- photoprism
- photoqt
- poedit
- pugixml
- python310Packages.openvino
- python311Packages.openvino
- rizinPlugins.rz-ghidra
- rpcs3
- stuntrally
- touchegg
- vkdt
- vkdt-wayland
- waylandpp
- waylandpp.bin
- waylandpp.dev
- waylandpp.devman
- waylandpp.doc
- waylandpp.lib
- xib2nib

Maybe @wegank wants to consider undrafting and merging.
