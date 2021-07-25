From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt-5: add qtWrapAllExecutables flag, default for Darwin
Date: Sun, 25 Jul 2021 10:19:00 +0000
Message-ID: <131378.c886178828@nixpkgs.nixlore.dev>
In-Reply-To: <131378@nixpkgs.nixlore.dev>
References: <131378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131378#issuecomment-886178828
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131378` at 9462675f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  21 packages marked as broken and skipped:

- colmapWithCuda
- easyeffects
- invoice2data
- keyfinder
- mame
- obs-studio-plugins.obs-ndi
- openems
- pdfdiff
- pulseeffects-legacy
- python38Packages.foxdot
- python38Packages.python-csxcad
- python38Packages.python-openems
- python39Packages.foxdot
- python39Packages.python-csxcad
- python39Packages.python-openems
- qlandkartegt
- sonic-pi
- tvheadend
- twinkle
- unicap
- xpdf

  22 packages failed to build:

- libsForQt512.karchive <https://gist.github.com/7cc972a57ddc4a14552a5cc7c6e5f0b6>
- libsForQt512.kauth <https://gist.github.com/33621a2548d9c14e9de9d80546f67103>
- libsForQt512.kcodecs <https://gist.github.com/4028407045532955be02beddb8d4a053>
- libsForQt512.kcompletion <https://gist.github.com/3430937e7b0435de1f04d4f83812eda2>
- libsForQt512.kconfig <https://gist.github.com/0e2faa7248efe2e0a8e4e7deafd88d8b>
- libsForQt512.kconfigwidgets <https://gist.github.com/ac4c2098717eccfef53df9eef1be11c0>
- libsForQt512.kcoreaddons <https://gist.github.com/7bc00b701b71fd720a79f9f283482838>
- libsForQt512.kcrash <https://gist.github.com/a9eeb249b6151167f8ed91cb45a20fe7>
- libsForQt512.kdbusaddons <https://gist.github.com/b1609fca1b8b1f349c5f8e996ac9bc11>
- libsForQt512.kdoctools <https://gist.github.com/585ed66590ba7d718faea56015daad58>
- libsForQt512.kglobalaccel <https://gist.github.com/9a1c3aa089929460b6fffd0729d439cd>
- libsForQt512.kguiaddons <https://gist.github.com/d8ba380e0d221eb103a7701df17763eb>
- libsForQt512.ki18n <https://gist.github.com/6906a4448c92f6101639b725e2fc213e>
- libsForQt512.kiconthemes <https://gist.github.com/ebcbf4ae50d676e0bcf85e59db7534ce>
- libsForQt512.kitemviews <https://gist.github.com/be13b7d9f79aadd2b84f591703a7dcc3>
- libsForQt512.kjobwidgets <https://gist.github.com/28e7847c339182c669c59b476478ee75>
- libsForQt512.kpackage <https://gist.github.com/e384214b7d043faf7fe500ecee3e0380>
- libsForQt512.kservice <https://gist.github.com/777325b5c3d49aa739f282281d317822>
- libsForQt512.ktextwidgets <https://gist.github.com/e84fd558cf34455d5220295b8f4a91b8>
- libsForQt512.kwidgetsaddons <https://gist.github.com/c3af0d59b351dc544310dc0b99fbc223>
- libsForQt512.kwindowsystem <https://gist.github.com/5807aa0ea67a03a24f52096a3970b015>
- libsForQt512.sonnet <https://gist.github.com/e5176b778598b8f255599d456210dc34>

  1481 packages skipped due to time constraints:

- AusweisApp2
- adwaita-qt
- aj-snapshot
- ajour
- albert
- ams
- android-file-transfer
- anki
- ankisyncd
- antimicroX
- ...

  68 packages built successfully:

- extra-cmake-modules (libsForQt5.extra-cmake-modules ,libsForQt515.extra-cmake-modules ,plasma5Packages.extra-cmake-modules)
- libsForQt5.breeze-icons (libsForQt515.breeze-icons ,plasma5Packages.breeze-icons)
- libsForQt5.karchive (libsForQt515.karchive ,plasma5Packages.karchive)
- libsForQt5.kauth (libsForQt515.kauth ,plasma5Packages.kauth)
- libsForQt5.kcodecs (libsForQt515.kcodecs ,plasma5Packages.kcodecs)
- libsForQt5.kcolorpicker (libsForQt515.kcolorpicker ,plasma5Packages.kcolorpicker)
- libsForQt5.kcompletion (libsForQt515.kcompletion ,plasma5Packages.kcompletion)
- libsForQt5.kconfig (libsForQt515.kconfig ,plasma5Packages.kconfig)
- libsForQt5.kconfigwidgets (libsForQt515.kconfigwidgets ,plasma5Packages.kconfigwidgets)
- libsForQt5.kcoreaddons (libsForQt515.kcoreaddons ,plasma5Packages.kcoreaddons)
- libsForQt5.kcrash (libsForQt515.kcrash ,plasma5Packages.kcrash)
- libsForQt5.kdbusaddons (libsForQt515.kdbusaddons ,plasma5Packages.kdbusaddons)
- libsForQt5.kdoctools (libsForQt515.kdoctools ,plasma5Packages.kdoctools)
- libsForQt5.kglobalaccel (libsForQt515.kglobalaccel ,plasma5Packages.kglobalaccel)
- libsForQt5.kguiaddons (libsForQt515.kguiaddons ,plasma5Packages.kguiaddons)
- libsForQt5.ki18n (libsForQt515.ki18n ,plasma5Packages.ki18n)
- libsForQt5.kiconthemes (libsForQt515.kiconthemes ,plasma5Packages.kiconthemes)
- libsForQt5.kimageannotator (libsForQt515.kimageannotator ,plasma5Packages.kimageannotator)
- libsForQt5.kitemviews (libsForQt515.kitemviews ,plasma5Packages.kitemviews)
- libsForQt5.kjobwidgets (libsForQt515.kjobwidgets ,plasma5Packages.kjobwidgets)
- libsForQt5.knotifications (libsForQt515.knotifications ,plasma5Packages.knotifications)
- libsForQt5.kpackage (libsForQt515.kpackage ,plasma5Packages.kpackage)
- libsForQt5.kplotting (libsForQt515.kplotting ,plasma5Packages.kplotting)
- libsForQt5.kservice (libsForQt515.kservice ,plasma5Packages.kservice)
- libsForQt5.ktextwidgets (libsForQt515.ktextwidgets ,plasma5Packages.ktextwidgets)
- libsForQt5.kwallet (libsForQt515.kwallet ,plasma5Packages.kwallet)
- libsForQt5.kwidgetsaddons (libsForQt515.kwidgetsaddons ,plasma5Packages.kwidgetsaddons)
- libsForQt5.kwindowsystem (libsForQt515.kwindowsystem ,plasma5Packages.kwindowsystem)
- libsForQt5.phonon (libsForQt515.phonon ,plasma5Packages.phonon)
- libsForQt5.plasma-wayland-protocols (libsForQt515.plasma-wayland-protocols ,plasma5Packages.plasma-wayland-protocols)
- libsForQt5.polkit-qt (libsForQt515.polkit-qt ,plasma5Packages.polkit-qt)
- libsForQt5.sonnet (libsForQt515.sonnet ,plasma5Packages.sonnet)
- libsForQt512.breeze-icons
- libsForQt512.extra-cmake-modules
- libsForQt512.kcolorpicker
- libsForQt512.kimageannotator
- libsForQt512.plasma-wayland-protocols
- libsForQt512.polkit-qt
- libsForQt514.breeze-icons
- libsForQt514.extra-cmake-modules
- libsForQt514.karchive
- libsForQt514.kauth
- libsForQt514.kcodecs
- libsForQt514.kcolorpicker
- libsForQt514.kcompletion
- libsForQt514.kconfig
- libsForQt514.kconfigwidgets
- libsForQt514.kcoreaddons
- libsForQt514.kcrash
- libsForQt514.kdbusaddons
- libsForQt514.kdoctools
- libsForQt514.kglobalaccel
- libsForQt514.kguiaddons
- libsForQt514.ki18n
- libsForQt514.kiconthemes
- libsForQt514.kimageannotator
- libsForQt514.kitemviews
- libsForQt514.kjobwidgets
- libsForQt514.kpackage
- libsForQt514.kservice
- libsForQt514.ktextwidgets
- libsForQt514.kwidgetsaddons
- libsForQt514.kwindowsystem
- libsForQt514.plasma-wayland-protocols
- libsForQt514.polkit-qt
- libsForQt514.sonnet
- lxqt.lxqt-build-tools
- qxmpp

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
