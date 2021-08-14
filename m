From: "pvonmoradi" <pvonmoradi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] Create embedded directory in pkgs/development/ and move embedded-dev-related software there
Date: Sat, 14 Aug 2021 15:40:34 +0000
Message-ID: <133653.c898909515@nixpkgs.nixlore.dev>
In-Reply-To: <133653@nixpkgs.nixlore.dev>
References: <133653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133653#issuecomment-898909515
X-GitHub-Login: pvonmoradi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that these changes are only limited to embedded-related packages inside `pkgs/development/`
Here is what `pkgs/development/embedded/` looks like after these changes:
```
λ tree embedded/
embedded/
├── arduino
│   ├── arduino-ci
│   │   └── default.nix
│   ├── arduino-cli
│   │   └── default.nix
│   ├── arduino-core
│   │   ├── default.nix
│   │   └── downloads.nix
│   ├── arduino-mk
│   │   └── default.nix
│   └── ino
│       └── default.nix
├── avrdude
│   └── default.nix
├── blackmagic
│   ├── default.nix
│   └── helper.sh
├── bossa
│   ├── bin2c.c
│   ├── bossa-no-applet-build.patch
│   └── default.nix
├── cc-tool
│   └── default.nix
├── easypdkprog
│   └── default.nix
├── fpga
│   ├── apio
│   │   └── default.nix
│   ├── ecpdap
│   │   └── default.nix
│   ├── fujprog
│   │   └── default.nix
│   ├── icestorm
│   │   └── default.nix
│   ├── lattice-diamond
│   │   └── default.nix
│   ├── openfpgaloader
│   │   └── default.nix
│   ├── tinyprog
│   │   └── default.nix
│   └── trellis
│       └── default.nix
├── gputils
│   └── default.nix
├── openocd
│   └── default.nix
├── platformio
│   ├── chrootenv.nix
│   ├── core.nix
│   ├── default.nix
│   ├── fix-searchpath.patch
│   ├── missing-udev-rules-nixos.patch
│   └── use-local-spdx-license-list.patch
├── stm32
│   ├── betaflight
│   │   └── default.nix
│   ├── inav
│   │   └── default.nix
│   ├── stm32cubemx
│   │   └── default.nix
│   └── stm32flash
│       └── default.nix
├── teensy-loader-cli
│   └── default.nix
├── uisp
│   └── default.nix
└── xc3sprog
    └── default.nix

33 directories, 37 files
```
