From: "haizaar" <haizaar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Advanced sound configuration doesn't work in Plasma
Date: Wed, 29 Jun 2022 14:48:21 +0000
Message-ID: <179515.c1170078510@nixpkgs.nixlore.dev>
In-Reply-To: <179515@nixpkgs.nixlore.dev>
References: <179515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179515#issuecomment-1170078510
X-GitHub-Login: haizaar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nothing at all unfortunately. Both in `journalctl --user` and the plain one.

Here is what gets printed in `journalctl --user` once I launch system settings:
```console
Jun 30 00:34:25 h******r krunner[8292]: kf.sonnet.core: No language dictionaries for the language: "en_US"
Jun 30 00:34:25 h******r krunner[8292]: kf.plasma.quick: Couldn't create KWindowShadow for View(0x7ffdd2be2b50)
Jun 30 00:34:25 h******r krunner[8292]: kf.plasma.quick: Couldn't create KWindowShadow for View(0x7ffdd2be2b50)
Jun 30 00:34:25 h******r krunner[8292]: kf.plasma.quick: Couldn't create KWindowShadow for View(0x7ffdd2be2b50)
Jun 30 00:34:25 h******r krunner[8292]: kf.plasma.quick: Couldn't create KWindowShadow for View(0x7ffdd2be2b50)
Jun 30 00:34:25 h******r krunner[8292]: kf.plasma.quick: Couldn't create KWindowShadow for View(0x7ffdd2be2b50)
Jun 30 00:34:25 h******r krunner[8292]: kf.plasma.quick: Couldn't create KWindowShadow for View(0x7ffdd2be2b50)
Jun 30 00:34:25 h******r krunner[8292]: kf.plasma.quick: Couldn't create KWindowShadow for View(0x7ffdd2be2b50)
Jun 30 00:34:25 h******r krunner[8292]: qt.qpa.wayland: Wayland does not support QWindow::requestActivate()
Jun 30 00:34:30 h******r systemd[1573]: Started systemsettings.
Jun 30 00:34:30 h******r kded5[8114]: org.kde.plasma.appmenu: Got an error
Jun 30 00:34:30 h******r kded5[8114]: org.kde.plasma.appmenu: Got an error
Jun 30 00:34:30 h******r krunner[54800]: kf.service.services: The desktop entry file "/run/current-system/sw/share/applications/kcm_krunnersettings.desktop" has Type= "Application" but no Exec line
Jun 30 00:34:30 h******r krunner[54800]: kf.service.sycoca: Invalid Service :  "/run/current-system/sw/share/applications/kcm_krunnersettings.desktop"
Jun 30 00:34:30 h******r krunner[54800]: QFSFileEngine::open: No file name specified
Jun 30 00:34:30 h******r krunner[54800]: kf.coreaddons.desktopparser: Error: Failed to open  ""
Jun 30 00:34:30 h******r krunner[54800]: QFileDevice::seek: IODevice is not open
Jun 30 00:34:30 h******r krunner[54800]: QFSFileEngine::open: No file name specified
Jun 30 00:34:30 h******r krunner[54800]: kf.coreaddons.desktopparser: Error: Failed to open  ""
Jun 30 00:34:30 h******r krunner[54800]: QFileDevice::seek: IODevice is not open
Jun 30 00:34:30 h******r krunner[54800]: kf.coreaddons: "Could not load plugin from kcm_pulseaudio: The shared library was not found."
Jun 30 00:34:30 h******r krunner[54800]: org.kde.plasma.pulseaudio: No GSettings schemas are installed on the system
Jun 30 00:34:30 h******r krunner[54800]: org.kde.plasma.pulseaudio: No GSettings schemas are installed on the system
Jun 30 00:34:30 h******r krunner[54800]: org.kde.plasma.pulseaudio: No GSettings schemas are installed on the system
Jun 30 00:34:30 h******r krunner[54800]: QQmlEngine::setContextForObject(): Object already has a QQmlContext
Jun 30 00:34:30 h******r krunner[54800]: qt.qpa.wayland: Wayland does not support QWindow::requestActivate()
```
