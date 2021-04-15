From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] lxqt: 0.16.0 -> 0.17.0
Date: Thu, 15 Apr 2021 22:42:19 +0000
Message-ID: <119577.c820772602@nixpkgs.nixlore.dev>
In-Reply-To: <119577@nixpkgs.nixlore.dev>
References: <119577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119577#issuecomment-820772602
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119577` at f34a8d03 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  30 packages built successfully:

- lxqt.compton-conf
- lxqt.libfm-qt
- lxqt.liblxqt
- lxqt.libqtxdg
- lxqt.libsysstat
- lxqt.lximage-qt
- lxqt.lxqt-about
- lxqt.lxqt-admin
- lxqt.lxqt-archiver
- lxqt.lxqt-build-tools
- lxqt.lxqt-config
- lxqt.lxqt-globalkeys
- lxqt.lxqt-notificationd
- lxqt.lxqt-openssh-askpass
- lxqt.lxqt-panel
- lxqt.lxqt-policykit
- lxqt.lxqt-powermanagement
- lxqt.lxqt-qtplugin
- lxqt.lxqt-runner
- lxqt.lxqt-session
- lxqt.lxqt-sudo
- lxqt.lxqt-themes
- lxqt.obconf-qt
- lxqt.pavucontrol-qt
- pcmanfm-qt (lxqt.pcmanfm-qt)
- lxqt.qps
- lxqt.qterminal
- lxqt.qtermwidget
- lxqt.screengrab
- virt-manager-qt

--------

Result of `nixpkgs-review pr 119577` at f34a8d03 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  30 packages built successfully:

- lxqt.compton-conf
- lxqt.libfm-qt
- lxqt.liblxqt
- lxqt.libqtxdg
- lxqt.libsysstat
- lxqt.lximage-qt
- lxqt.lxqt-about
- lxqt.lxqt-admin
- lxqt.lxqt-archiver
- lxqt.lxqt-build-tools
- lxqt.lxqt-config
- lxqt.lxqt-globalkeys
- lxqt.lxqt-notificationd
- lxqt.lxqt-openssh-askpass
- lxqt.lxqt-panel
- lxqt.lxqt-policykit
- lxqt.lxqt-powermanagement
- lxqt.lxqt-qtplugin
- lxqt.lxqt-runner
- lxqt.lxqt-session
- lxqt.lxqt-sudo
- lxqt.lxqt-themes
- lxqt.obconf-qt
- lxqt.pavucontrol-qt
- pcmanfm-qt (lxqt.pcmanfm-qt)
- lxqt.qps
- lxqt.qterminal
- lxqt.qtermwidget
- lxqt.screengrab
- virt-manager-qt

  1 suggestion:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

sudo is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/desktops/lxqt/lxqt-sudo/default.nix:35:3:
```
   |
35 |   buildInputs = [
   |   ^
```
