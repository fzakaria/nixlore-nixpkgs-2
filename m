From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/64] deepin desktop environment: v20 -> v23Beta
Date: Sat, 28 Oct 2023 01:05:30 +0000
Message-ID: <257400.c1783647165@nixpkgs.nixlore.dev>
In-Reply-To: <257400@nixpkgs.nixlore.dev>
References: <257400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257400#issuecomment-1783647165
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Played around in a VM, everything i tried worked except the video player, but MPV had the same issue so it is likely the vm setup that did it.

![Screenshot from 2023-10-28 02-48-18](https://github.com/NixOS/nixpkgs/assets/140964/f916c1d9-3e2d-473c-8727-695697b372b3)
![Screenshot from 2023-10-28 02-48-40](https://github.com/NixOS/nixpkgs/assets/140964/727d4924-30d2-4b5c-8758-635e1f68e075)
![Screenshot from 2023-10-28 02-48-57](https://github.com/NixOS/nixpkgs/assets/140964/a0f08550-59a9-4452-b085-51010f2f5f87)
![Screenshot from 2023-10-28 02-49-13](https://github.com/NixOS/nixpkgs/assets/140964/686cb83b-b406-4fa7-803f-eda7c8066016)
![Screenshot from 2023-10-28 02-49-56](https://github.com/NixOS/nixpkgs/assets/140964/0c2c969e-26a8-4698-90b4-d2a40b18403f)
![Screenshot from 2023-10-28 02-50-23](https://github.com/NixOS/nixpkgs/assets/140964/4e9d9f81-719e-4e55-926d-95e3345e6ac2)
![Screenshot from 2023-10-28 02-50-52](https://github.com/NixOS/nixpkgs/assets/140964/62d711de-4fd9-4a58-a2f9-8a021611d2c2)
![Screenshot from 2023-10-28 02-51-30](https://github.com/NixOS/nixpkgs/assets/140964/9635c509-67ec-427c-97d1-a96df43ff177)
![Screenshot from 2023-10-28 02-55-02](https://github.com/NixOS/nixpkgs/assets/140964/dfd11b43-e5b8-4c87-b7c7-b69458782480)
![Screenshot from 2023-10-28 02-56-46](https://github.com/NixOS/nixpkgs/assets/140964/8c22adc4-57f4-4d6e-bb4d-62b7cb0a7bfb)
![Screenshot from 2023-10-28 02-56-53](https://github.com/NixOS/nixpkgs/assets/140964/0e70d4aa-42c5-48ed-8946-c2f261fc33fc)
![Screenshot from 2023-10-28 02-59-20](https://github.com/NixOS/nixpkgs/assets/140964/bec70ea5-126e-427d-88ea-de4e36884a0f)
![Screenshot from 2023-10-28 03-00-25](https://github.com/NixOS/nixpkgs/assets/140964/5eb8f92a-50f8-4948-8809-57783a350d06)
![Screenshot from 2023-10-28 03-00-40](https://github.com/NixOS/nixpkgs/assets/140964/db401a95-2363-4206-93de-366b4661786d)
![Screenshot from 2023-10-28 03-00-43](https://github.com/NixOS/nixpkgs/assets/140964/e0e2cf96-5a23-495c-a5ee-3bdddba99646)
![Screenshot from 2023-10-28 03-01-46](https://github.com/NixOS/nixpkgs/assets/140964/7f0d637f-51c0-494a-b966-8bc4747efa6c)
![Screenshot from 2023-10-28 03-02-06](https://github.com/NixOS/nixpkgs/assets/140964/f3a0ef6e-3850-4158-a276-b868ee7f2670)

---

Result of `nixpkgs-review pr 257400` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- deepin.deepin-clone

  2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  73 packages built:

- deepin.dde-account-faces
- deepin.dde-api
- deepin.dde-app-services
- deepin.dde-appearance
- deepin.dde-application-manager
- deepin.dde-calendar
- deepin.dde-clipboard
- deepin.dde-control-center
- deepin.dde-control-center.dev
- deepin.dde-daemon
- deepin.dde-device-formatter
- deepin.dde-dock
- deepin.dde-dock.dev
- deepin.dde-file-manager
- deepin.dde-gsettings-schemas
- deepin.dde-launcher
- deepin.dde-launchpad
- deepin.dde-network-core
- deepin.dde-polkit-agent
- deepin.dde-qt-dbus-factory
- deepin.dde-session
- deepin.dde-session-shell
- deepin.dde-session-shell.dev
- deepin.dde-session-ui
- deepin.dde-widgets
- deepin.deepin-album
- deepin.deepin-calculator
- deepin.deepin-camera
- deepin.deepin-compressor
- deepin.deepin-desktop-schemas
- deepin.deepin-desktop-theme
- deepin.deepin-draw
- deepin.deepin-editor
- deepin.deepin-image-viewer
- deepin.deepin-kwin
- deepin.deepin-kwin.dev
- deepin.deepin-movie-reborn
- deepin.deepin-movie-reborn.dev
- deepin.deepin-music
- deepin.deepin-ocr-plugin-manager
- deepin.deepin-pdfium
- deepin.deepin-picker
- deepin.deepin-pw-check
- deepin.deepin-reader
- deepin.deepin-screen-recorder
- deepin.deepin-screensaver
- deepin.deepin-service-manager
- deepin.deepin-shortcut-viewer
- deepin.deepin-system-monitor
- deepin.deepin-terminal
- deepin.deepin-turbo
- deepin.deepin-voice-note
- deepin.deepin-wallpapers
- deepin.dpa-ext-gnomekeyring
- deepin.dtkcommon
- deepin.dtkcore
- deepin.dtkcore.dev
- deepin.dtkcore.doc
- deepin.dtkdeclarative
- deepin.dtkdeclarative.dev
- deepin.dtkdeclarative.doc
- deepin.dtkgui
- deepin.dtkgui.dev
- deepin.dtkgui.doc
- deepin.dtkwidget
- deepin.dtkwidget.dev
- deepin.dtkwidget.doc
- deepin.dwayland
- deepin.image-editor
- deepin.qt5integration
- deepin.qt5platform-plugins
- deepin.startdde
- deepin.util-dfm
