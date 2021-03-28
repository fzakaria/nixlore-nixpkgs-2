From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jq: add configuration option to disable regex support
Date: Sun, 28 Mar 2021 21:07:57 +0000
Message-ID: <117895.c808959593@nixpkgs.nixlore.dev>
In-Reply-To: <117895@nixpkgs.nixlore.dev>
References: <117895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117895#issuecomment-808959593
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117895` at 406ea2a0 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- linuxPackages-libre.sysdig
- linuxPackages_4_4.sysdig
- linuxPackages_4_9.sysdig
- linuxPackages_hardkernel_4_14.sysdig
- linuxPackages_hardkernel_latest.sysdig
- linuxPackages_latest-libre.sysdig

  3 packages failed to build:

- oq
- python38Packages.jq
- python39Packages.jq

  30 packages skipped due to time constraints:

- anki
- ankisyncd
- code-server
- corectrl
- hydrus
- jellyfin-mpv-shim
- linuxPackages.sysdig (linuxPackages_5_4.sysdig)
- linuxPackages_4_14.sysdig
- linuxPackages_4_19.sysdig
- linuxPackages_5_10.sysdig
- ...

  76 packages built successfully:

- bash-my-aws
- cargo-download
- carnix
- celluloid
- chrome-gnome-shell
- common-updater-scripts
- curaLulzbot
- curseradio
- dune-release
- element-desktop
- glslang
- google-cloud-sdk (google-cloud-sdk-gce)
- hydra-unstable
- i3-layout-manager
- ijq
- imgur-screenshot
- jftui
- jq
- kodi-cli
- libplacebo
- lutris
- lutris-free
- lutris-unwrapped
- memtest86-efi
- minitube
- monado
- mpc-qt
- mpv
- mpv-unwrapped
- mpvScripts.mpris
- nix-direnv
- nix-prefetch
- nix-prefetch-docker
- nix-update
- nixFlakes (nixUnstable)
- nixos-generators
- nixos-rebuild
- nixpkgs-review
- ocamlformat (ocamlformat_0_17_0)
- ocamlformat_0_11_0
- ocamlformat_0_12
- ocamlformat_0_13_0
- ocamlformat_0_14_0
- ocamlformat_0_14_1
- ocamlformat_0_14_2
- ocamlformat_0_14_3
- ocamlformat_0_15_0
- ocamlformat_0_15_1
- ocamlformat_0_16_0
- pb_cli
- playonlinux
- python38Packages.mpv
- yq (python38Packages.yq)
- python39Packages.mpv
- python39Packages.yq
- qimgv
- qmplay2
- r2mod_cli
- rmount
- rofi-systemd
- slack-cli
- somafm-cli
- sublime-music
- sway-contrib.grimshot
- systemfd
- todoman
- toml2nix
- twa
- vscode-extensions.matklad.rust-analyzer
- vscode-extensions.ms-vscode.cpptools
- vscode-extensions.ms-vsliveshare.vsliveshare
- vulkan-extension-layer
- vulkan-tools
- vulkan-validation-layers
- xrgears
- ytfzf

  1 suggestion:

- warning: unused-argument

Unused argument: `nixosTests`.
Near pkgs/development/tools/jq/default.nix:1:16:
```
  |
1 | { lib, stdenv, nixosTests, fetchurl, autoreconfHook
  |                ^
```
