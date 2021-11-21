From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] retroArchCores: remove, retroarchFull: init, retroarch: use fixed paths on "libretro_info_path"
Date: Sun, 21 Nov 2021 01:21:09 +0000
Message-ID: <146714.c974736746@nixpkgs.nixlore.dev>
In-Reply-To: <146714@nixpkgs.nixlore.dev>
References: <146714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146714#issuecomment-974736746
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Saw this PR that should be included from MAME 0.225 and above (we use 0.227 currently), so I think it is safe to enable parallel building in everything, except for older MAME cores: [mamedev/mame#7279](https://github.com/mamedev/mame/pull/7279).
>
> Restart my build from zero (hope this is faster though, building the latest version of MAME in special is very slow without parallel building).

Seems like it was a good idea, it build much faster:

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- nixos-install-tools

  82 packages built:

- kodi-retroarch-advanced-launchers (xbmc-retroarch-advanced-launchers)
- kodiPackages.libretro-genplus
- kodiPackages.libretro-mgba
- kodiPackages.libretro-snes9x
- libretro.atari800
- libretro.beetle-gba
- libretro.beetle-lynx
- libretro.beetle-ngp
- libretro.beetle-pce-fast
- libretro.beetle-pcfx
- libretro.beetle-psx
- libretro.beetle-psx-hw
- libretro.beetle-saturn
- libretro.beetle-saturn-hw
- libretro.beetle-snes
- libretro.beetle-supergrafx
- libretro.beetle-vb
- libretro.beetle-wswan
- libretro.bluemsx
- libretro.bsnes-mercury
- libretro.citra
- libretro.desmume
- libretro.desmume2015
- libretro.dolphin
- libretro.dosbox
- libretro.eightyone
- libretro.fbalpha2012
- libretro.fbneo
- libretro.fceumm
- libretro.flycast
- libretro.fmsx
- libretro.freeintv
- libretro.gambatte
- libretro.genesis-plus-gx
- libretro.gpsp
- libretro.gw
- libretro.handy
- libretro.hatari
- libretro.mame
- libretro.mame2000
- libretro.mame2003
- libretro.mame2003-plus
- libretro.mame2010
- libretro.mame2015
- libretro.mame2016
- libretro.mesen
- libretro.meteor
- libretro.mgba
- libretro.mupen64plus
- libretro.neocd
- libretro.nestopia
- libretro.np2kai
- libretro.o2em
- libretro.opera
- libretro.parallel-n64
- libretro.pcsx_rearmed
- libretro.picodrive
- libretro.play
- libretro.ppsspp
- libretro.prboom
- libretro.prosystem
- libretro.quicknes
- libretro.sameboy
- libretro.scummvm
- libretro.smsplus-gx
- libretro.snes9x
- libretro.snes9x2002
- libretro.snes9x2005
- libretro.snes9x2010
- libretro.stella
- libretro.stella2014
- libretro.tgbdual
- libretro.thepowdertoy
- libretro.tic80
- libretro.vba-m
- libretro.vba-next
- libretro.vecx
- libretro.virtualjaguar
- libretro.yabause
- retroarch
- retroarchBare
- retroarchFull
