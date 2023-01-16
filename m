From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] fmt: fmt_7 -> fmt_9
Date: Mon, 16 Jan 2023 00:41:27 +0000
Message-ID: <208834.c1383306468@nixpkgs.nixlore.dev>
In-Reply-To: <208834@nixpkgs.nixlore.dev>
References: <208834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208834#issuecomment-1383306468
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added the new pkg `rocsolver` to the commits where `fmt_7` is pinned and the removed again, since it builds with `fmt_9`. Rebased to the latest master commit.

Failing pkgs are unrelated from this PR, see Hydra builds.

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  13 packages marked as broken and skipped:

- python310Packages.qiskit
- python310Packages.qiskit-aer
- python310Packages.qiskit-finance
- python310Packages.qiskit-ibmq-provider
- python310Packages.qiskit-ignis
- python310Packages.qiskit-nature
- python310Packages.qiskit-optimization
- python311Packages.qiskit-aer
- python311Packages.qiskit-finance
- python311Packages.qiskit-ibmq-provider
- python311Packages.qiskit-ignis
- python311Packages.qiskit-nature
- python311Packages.qiskit-optimization

  5 packages failed to build:

- jami-client
- jami-daemon
- python310Packages.bpycv
- python310Packages.vowpalwabbit
- python311Packages.vowpalwabbit

  55 packages built:

- adlplug
- bencode
- blender
- blender-hip
- ceph
- ceph-client
- ceph-csi
- d-seams
- devilutionx
- dolphin-emu-primehack
- easyrpg-player
- embree
- embree2
- ericw-tools
- fcitx5
- fcitx5-chewing
- fcitx5-chinese-addons
- fcitx5-configtool
- fcitx5-gtk
- fcitx5-hangul
- fcitx5-lua
- fcitx5-m17n
- fcitx5-mozc
- fcitx5-rime
- fcitx5-table-extra
- fcitx5-table-other
- fcitx5-unikey
- fcitx5-with-addons
- fmt
- kmsxx
- kompute
- libceph
- libime
- libsForQt5.fcitx5-qt
- litecoin
- litecoind
- mkvtoolnix
- mkvtoolnix-cli
- mpd
- mpd-small
- mpvScripts.convert
- openimageio
- opnplug
- osl
- osm2pgsql
- pcsx2
- python310Packages.kmsxx (python311Packages.kmsxx)
- qemu_full
- rocsolver
- samba4Full
- torrenttools
- trenchbroom
- wdt
- zeroad
- zeroadPackages.zeroad-unwrapped
