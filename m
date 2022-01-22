From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] retroarch: 1.9.14 -> 1.10.0; libretro: unstable-2021-12-06 -> unstable-2022-01-21; libretro.citra-canary: init at unstable-2022-01-21
Date: Sat, 22 Jan 2022 03:46:55 +0000
Message-ID: <156101.c1019035496@nixpkgs.nixlore.dev>
In-Reply-To: <156101@nixpkgs.nixlore.dev>
References: <156101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156101#issuecomment-1019035496
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested:
- atari800
- beetle-gba
- beetle-neopop
- beetle-psx
- beetle-psx-hw
- beetle-snes
- blastem
- bsnes
- bsnes-hd
- desmume
- fbneo
- flycast
- genesis-plus-gx
- gpsp
- mame
- melon-ds
- mesen-s
- meteor
- mgba
- mupen64-next
- parallel-n64
- pcsx-rearmed
- pcsx2
- picodrive
- play!
- ppsspp
- snes9x
- stella
- swanstation
- vba-m
- vba-next

Also tested using `programs.gamemode.enable` to see if it enables the system optimizations. Works perfectly.
