From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] plasma5: 5.21.5 -> 5.22
Date: Fri, 18 Jun 2021 22:11:53 +0000
Message-ID: <127389.c864298029@nixpkgs.nixlore.dev>
In-Reply-To: <127389@nixpkgs.nixlore.dev>
References: <127389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127389#issuecomment-864298029
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 127389` at 4f0a6948 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  34 packages failed to build:

- libsForQt512.karchive <https://gist.github.com/2c0d3421cf3dd3774b834b1308038f2f>
- libsForQt512.kdecoration <https://gist.github.com/f3b747b8ccd617f2c593c4913fd1bb8b>
- libsForQt512.ki18n <https://gist.github.com/e02c2529f7c1b00d2ee783612789cc0d>
- libsForQt514.karchive <https://gist.github.com/8fec720eefe5bb5217e567bd2a74f62a>
- libsForQt514.kauth <https://gist.github.com/897d544759a02ba56941a765dd9fcb6e>
- libsForQt514.kcodecs <https://gist.github.com/9a17a80ed03c3ec4e9b32cb74de81c23>
- libsForQt514.kconfig <https://gist.github.com/7b0e363dfd3c3578f30fad93e28a7c97>
- libsForQt514.kconfigwidgets <https://gist.github.com/3c7641a02b179aa711f269630e0d782b>
- libsForQt514.kcoreaddons <https://gist.github.com/1743dd9754656ab6def1293d3c909ad7>
- libsForQt514.kcrash <https://gist.github.com/df314be527bc0886e783dec946dc73d9>
- libsForQt514.kdbusaddons <https://gist.github.com/286ff55fc8e456113eaea3fb93227b1d>
- libsForQt514.kdecoration <https://gist.github.com/25fd9a840dd417aa3d6a13045ed94221>
- libsForQt514.kdoctools <https://gist.github.com/9512634bf1abfe3780ad1744438ea32d>
- libsForQt514.kgamma5 <https://gist.github.com/1e1bd2316e2b5ae41b6327be3b9f8b04>
- libsForQt514.kguiaddons <https://gist.github.com/74e589cf183682401cb99f2bdc1dfdc1>
- libsForQt514.ki18n <https://gist.github.com/a2c57cbbd8c34376f20bd3b4d2f55131>
- libsForQt514.kiconthemes <https://gist.github.com/78e9912e55d52e236fa5602379e14fc8>
- libsForQt514.kidletime <https://gist.github.com/b43a70e7074fdd78e262d67785bc4e43>
- libsForQt514.kirigami2 <https://gist.github.com/57531c882104374ba689b01a2bced4e3>
- libsForQt514.kitemviews <https://gist.github.com/4a029111d24e16a506be2453e5230756>
- libsForQt514.knotifications <https://gist.github.com/60e1a8afc3b4f69fed7693c293dd62b0>
- libsForQt514.kpty <https://gist.github.com/343d8b3ef44a62941d5065884490e239>
- libsForQt514.kservice <https://gist.github.com/6b0c5cbdbac65c493a80c9317cb6e229>
- libsForQt514.ksshaskpass <https://gist.github.com/838d1cc6a3bd51b9dcee6da74d284550>
- libsForQt514.kwallet <https://gist.github.com/91eb99d90142ba3f57d10e3cdfe4ffc5>
- libsForQt514.kwallet-pam <https://gist.github.com/64f4ad0468ed204fe814b17b932306a8>
- libsForQt514.kwayland <https://gist.github.com/0d5bf6ccf96b7dde2e1448b01e1ae0ad>
- libsForQt514.kwayland-integration <https://gist.github.com/d64021d973496646d5078f5884776b4b>
- libsForQt514.kwidgetsaddons <https://gist.github.com/a4ce1b7eb0bae2bfa2bd91c2a1bae873>
- libsForQt514.kwindowsystem <https://gist.github.com/0a787fc7d7d750aa105e2b04ef26c0c7>
- libsForQt514.kwrited <https://gist.github.com/889ae4a9946eb68f579d743aed7d6714>
- libsForQt514.layer-shell-qt <https://gist.github.com/c306c7ac9b22cc6a8f8519faf8346cdc>
- libsForQt514.polkit-kde-agent <https://gist.github.com/316e01821a3e3a301d5776dc0be4420d>
- libsForQt514.qqc2-breeze-style <https://gist.github.com/a77602f24229c0c24f70f4c76fe6a31e>

  997 packages skipped due to time constraints:

- ajour
- amarok (amarok-kf5)
- angelfish
- antimicroX
- bcompare
- beauty-line-icon-theme
- calamares
- calligra
- colord-kde
- corectrl
- ...

  51 packages built successfully:

- extra-cmake-modules (libsForQt5.extra-cmake-modules ,libsForQt515.extra-cmake-modules ,plasma5Packages.extra-cmake-modules)
- libsForQt5.breeze-grub (libsForQt515.breeze-grub ,plasma5Packages.breeze-grub)
- libsForQt5.breeze-icons (libsForQt515.breeze-icons ,plasma5Packages.breeze-icons)
- libsForQt5.breeze-plymouth (libsForQt515.breeze-plymouth ,plasma5Packages.breeze-plymouth)
- libsForQt5.karchive (libsForQt515.karchive ,plasma5Packages.karchive)
- libsForQt5.kauth (libsForQt515.kauth ,plasma5Packages.kauth)
- libsForQt5.kcodecs (libsForQt515.kcodecs ,plasma5Packages.kcodecs)
- libsForQt5.kconfig (libsForQt515.kconfig ,plasma5Packages.kconfig)
- libsForQt5.kconfigwidgets (libsForQt515.kconfigwidgets ,plasma5Packages.kconfigwidgets)
- libsForQt5.kcoreaddons (libsForQt515.kcoreaddons ,plasma5Packages.kcoreaddons)
- libsForQt5.kcrash (libsForQt515.kcrash ,plasma5Packages.kcrash)
- libsForQt5.kdbusaddons (libsForQt515.kdbusaddons ,plasma5Packages.kdbusaddons)
- libsForQt5.kdecoration (libsForQt515.kdecoration ,plasma5Packages.kdecoration)
- libsForQt5.kdoctools (libsForQt515.kdoctools ,plasma5Packages.kdoctools)
- libsForQt5.kgamma5 (libsForQt515.kgamma5 ,plasma5Packages.kgamma5)
- libsForQt5.kguiaddons (libsForQt515.kguiaddons ,plasma5Packages.kguiaddons)
- libsForQt5.ki18n (libsForQt515.ki18n ,plasma5Packages.ki18n)
- libsForQt5.kiconthemes (libsForQt515.kiconthemes ,plasma5Packages.kiconthemes)
- libsForQt5.kidletime (libsForQt515.kidletime ,plasma5Packages.kidletime)
- libsForQt5.kirigami2 (libsForQt515.kirigami2 ,plasma5Packages.kirigami2)
- libsForQt5.kitemviews (libsForQt515.kitemviews ,plasma5Packages.kitemviews)
- libsForQt5.knotifications (libsForQt515.knotifications ,plasma5Packages.knotifications)
- libsForQt5.kpty (libsForQt515.kpty ,plasma5Packages.kpty)
- libsForQt5.kservice (libsForQt515.kservice ,plasma5Packages.kservice)
- libsForQt5.ksshaskpass (libsForQt515.ksshaskpass ,plasma5Packages.ksshaskpass)
- libsForQt5.kwallet (libsForQt515.kwallet ,plasma5Packages.kwallet)
- libsForQt5.kwallet-pam (libsForQt515.kwallet-pam ,plasma5Packages.kwallet-pam)
- libsForQt5.kwayland (libsForQt515.kwayland ,plasma5Packages.kwayland)
- libsForQt5.kwayland-integration (libsForQt515.kwayland-integration ,plasma5Packages.kwayland-integration)
- libsForQt5.kwidgetsaddons (libsForQt515.kwidgetsaddons ,plasma5Packages.kwidgetsaddons)
- libsForQt5.kwindowsystem (libsForQt515.kwindowsystem ,plasma5Packages.kwindowsystem)
- libsForQt5.kwrited (libsForQt515.kwrited ,plasma5Packages.kwrited)
- libsForQt5.layer-shell-qt (libsForQt515.layer-shell-qt ,plasma5Packages.layer-shell-qt)
- libsForQt5.libkscreen (libsForQt515.libkscreen ,plasma5Packages.libkscreen)
- libsForQt5.phonon (libsForQt515.phonon ,plasma5Packages.phonon)
- libsForQt5.plasma-wayland-protocols (libsForQt515.plasma-wayland-protocols ,plasma5Packages.plasma-wayland-protocols)
- libsForQt5.plasma-workspace-wallpapers (libsForQt515.plasma-workspace-wallpapers ,plasma5Packages.plasma-workspace-wallpapers)
- libsForQt5.polkit-kde-agent (libsForQt515.polkit-kde-agent ,plasma5Packages.polkit-kde-agent)
- libsForQt5.qqc2-breeze-style (libsForQt515.qqc2-breeze-style ,plasma5Packages.qqc2-breeze-style)
- libsForQt512.breeze-grub
- libsForQt512.breeze-plymouth
- libsForQt512.extra-cmake-modules
- libsForQt512.plasma-wayland-protocols
- libsForQt512.plasma-workspace-wallpapers
- libsForQt514.breeze-grub
- libsForQt514.breeze-icons
- libsForQt514.breeze-plymouth
- libsForQt514.extra-cmake-modules
- libsForQt514.phonon
- libsForQt514.plasma-wayland-protocols
- libsForQt514.plasma-workspace-wallpapers

  2 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

util-linux is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/desktops/plasma-5/discover.nix:37:3:
```
   |
37 |   buildInputs = [
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`fdl12` is a deprecated license, please check if project uses `fdl12Plus` or `fdl12Only` and change `meta.license` accordingly.

Near pkgs/desktops/plasma-5/default.nix:95:17:
```
   |
95 |                 license = meta.license or license;
   |                 ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 127389` at 9abd643e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  42 packages failed to build:

- libsForQt512.karchive <https://gist.github.com/d2a38b0be724becd225796bc7e3c84a2>
- libsForQt512.kauth <https://gist.github.com/faeab2166a1d5ad44e77edb4edb35b64>
- libsForQt512.kcodecs <https://gist.github.com/4655f3cbac1bab3b163269a98d2b98e3>
- libsForQt512.kcoreaddons <https://gist.github.com/0d3e87602dce55c8f07b3903ec58b92d>
- libsForQt512.kcrash <https://gist.github.com/4eb25755efd011bef98456705f96585b>
- libsForQt512.kdbusaddons <https://gist.github.com/c69692bc6c0ef653af6b75cea6f8f7fe>
- libsForQt512.kdecoration <https://gist.github.com/8f4c4ecdbb0315f9824f269f5196e5bc>
- libsForQt512.kdnssd <https://gist.github.com/a70806f2c90a4bb683577762dde7b144>
- libsForQt512.kdoctools <https://gist.github.com/01e1c6894ddf5835a8b999828f6084dc>
- libsForQt512.kguiaddons <https://gist.github.com/76cae008ad2e102850f659519fb421f1>
- libsForQt512.kholidays <https://gist.github.com/602a7deba4f5bb54cd2bf5e27d506ca1>
- libsForQt512.ki18n <https://gist.github.com/cc8b02f3304574219f1caa264f041dfb>
- libsForQt512.kidletime <https://gist.github.com/9bbfdc19f2f94afd23ef0eed14cf0725>
- libsForQt512.kitemmodels <https://gist.github.com/8758bc02a6dd0e8d04fe9062f8f1a859>
- libsForQt512.kitemviews <https://gist.github.com/ccb9872e1c8fe1807be64686d9584819>
- libsForQt512.kplotting <https://gist.github.com/caa04a78ee543a2ba611541a528ef10e>
- libsForQt512.kpty <https://gist.github.com/8c7a968a35a411fc41a5261186c9e83d>
- libsForQt512.kunitconversion <https://gist.github.com/95b8eff14f1507a03fb2424bd847e7cd>
- libsForQt512.kwindowsystem <https://gist.github.com/56450332e7a1a8f86e78b7565a5a6f97>
- libsForQt512.oxygen-icons5 <https://gist.github.com/ff6075ed092fb21615a229e2ddb6e992>
- libsForQt512.prison <https://gist.github.com/8b49d8b5b4a0e1fbdd4bc5cb134fa68b>
- libsForQt514.karchive <https://gist.github.com/1fbd2b5db2748bc5515978d46ca44252>
- libsForQt514.kauth <https://gist.github.com/d5378abb3f35eb90d8648c64e9d0cc28>
- libsForQt514.kcodecs <https://gist.github.com/640f841f0e6eb5634fb099245d674210>
- libsForQt514.kcoreaddons <https://gist.github.com/b10891cf55954af708e2fdb9124afafd>
- libsForQt514.kcrash <https://gist.github.com/387bd0fa1378a634b1f4fce03f0584be>
- libsForQt514.kdbusaddons <https://gist.github.com/3f498af74a4193fa573d56209838f8ee>
- libsForQt514.kdecoration <https://gist.github.com/4b5fd829ebade0bd95f6d4d8713b1f10>
- libsForQt514.kdnssd <https://gist.github.com/a129fb8d5da927da4452a172919be334>
- libsForQt514.kdoctools <https://gist.github.com/1a8075ecea328e2b358a55b353ce283d>
- libsForQt514.kguiaddons <https://gist.github.com/d2da0017adf99f50c43a30bbdc3c9359>
- libsForQt514.kholidays <https://gist.github.com/e4eff2f797ba4d533c18f3916064c3ed>
- libsForQt514.ki18n <https://gist.github.com/42ed7a6db99a942f69f708db1afebfbb>
- libsForQt514.kidletime <https://gist.github.com/64e0da7ad4307e42ecbc7acbd3d7ba46>
- libsForQt514.kitemmodels <https://gist.github.com/9655d8d05c4bdbc93df4a23153bfbafd>
- libsForQt514.kitemviews <https://gist.github.com/241eef5416d03ce147d8ee542d352925>
- libsForQt514.kplotting <https://gist.github.com/ab7a9983bc5895ef3359f0999af973d0>
- libsForQt514.kpty <https://gist.github.com/09641e4f03aedb4b3038ae3adf090e66>
- libsForQt514.kunitconversion <https://gist.github.com/359b071ad15ddfb01de7ff1f97e4e1e0>
- libsForQt514.kwindowsystem <https://gist.github.com/c00dc0e051312685d650450c471f7060>
- libsForQt514.oxygen-icons5 <https://gist.github.com/319b8641f4be9a1e4ab53f3c3998c394>
- libsForQt514.prison <https://gist.github.com/8afe3b87ed9272019f9d7e4d6b809f90>

  928 packages skipped due to time constraints:

- ajour
- antimicroX
- beauty-line-icon-theme
- calamares
- calligra
- corectrl
- crow-translate
- dfilemanager
- digikam
- drawpile
- ...

  64 packages built successfully:

- extra-cmake-modules (libsForQt5.extra-cmake-modules ,libsForQt515.extra-cmake-modules ,plasma5Packages.extra-cmake-modules)
- kaidan
- libsForQt5.breeze-grub (libsForQt515.breeze-grub ,plasma5Packages.breeze-grub)
- libsForQt5.breeze-icons (libsForQt515.breeze-icons ,plasma5Packages.breeze-icons)
- libsForQt5.breeze-plymouth (libsForQt515.breeze-plymouth ,plasma5Packages.breeze-plymouth)
- libsForQt5.kapidox (libsForQt515.kapidox ,plasma5Packages.kapidox)
- libsForQt5.karchive (libsForQt515.karchive ,plasma5Packages.karchive)
- libsForQt5.kauth (libsForQt515.kauth ,plasma5Packages.kauth)
- libsForQt5.kcodecs (libsForQt515.kcodecs ,plasma5Packages.kcodecs)
- libsForQt5.kcompletion (libsForQt515.kcompletion ,plasma5Packages.kcompletion)
- libsForQt5.kconfig (libsForQt515.kconfig ,plasma5Packages.kconfig)
- libsForQt5.kconfigwidgets (libsForQt515.kconfigwidgets ,plasma5Packages.kconfigwidgets)
- libsForQt5.kcoreaddons (libsForQt515.kcoreaddons ,plasma5Packages.kcoreaddons)
- libsForQt5.kcrash (libsForQt515.kcrash ,plasma5Packages.kcrash)
- libsForQt5.kdbusaddons (libsForQt515.kdbusaddons ,plasma5Packages.kdbusaddons)
- libsForQt5.kdecoration (libsForQt515.kdecoration ,plasma5Packages.kdecoration)
- libsForQt5.kdesu (libsForQt515.kdesu ,plasma5Packages.kdesu)
- libsForQt5.kdnssd (libsForQt515.kdnssd ,plasma5Packages.kdnssd)
- libsForQt5.kdoctools (libsForQt515.kdoctools ,plasma5Packages.kdoctools)
- libsForQt5.kemoticons (libsForQt515.kemoticons ,plasma5Packages.kemoticons)
- libsForQt5.kgamma5 (libsForQt515.kgamma5 ,plasma5Packages.kgamma5)
- libsForQt5.kguiaddons (libsForQt515.kguiaddons ,plasma5Packages.kguiaddons)
- libsForQt5.kholidays (libsForQt515.kholidays ,plasma5Packages.kholidays)
- libsForQt5.ki18n (libsForQt515.ki18n ,plasma5Packages.ki18n)
- libsForQt5.kiconthemes (libsForQt515.kiconthemes ,plasma5Packages.kiconthemes)
- libsForQt5.kidletime (libsForQt515.kidletime ,plasma5Packages.kidletime)
- libsForQt5.kirigami2 (libsForQt515.kirigami2 ,plasma5Packages.kirigami2)
- libsForQt5.kitemmodels (libsForQt515.kitemmodels ,plasma5Packages.kitemmodels)
- libsForQt5.kitemviews (libsForQt515.kitemviews ,plasma5Packages.kitemviews)
- libsForQt5.kjobwidgets (libsForQt515.kjobwidgets ,plasma5Packages.kjobwidgets)
- libsForQt5.knotifications (libsForQt515.knotifications ,plasma5Packages.knotifications)
- libsForQt5.kpackage (libsForQt515.kpackage ,plasma5Packages.kpackage)
- libsForQt5.kplotting (libsForQt515.kplotting ,plasma5Packages.kplotting)
- libsForQt5.kpty (libsForQt515.kpty ,plasma5Packages.kpty)
- libsForQt5.kservice (libsForQt515.kservice ,plasma5Packages.kservice)
- libsForQt5.ksshaskpass (libsForQt515.ksshaskpass ,plasma5Packages.ksshaskpass)
- libsForQt5.ktextwidgets (libsForQt515.ktextwidgets ,plasma5Packages.ktextwidgets)
- libsForQt5.kunitconversion (libsForQt515.kunitconversion ,plasma5Packages.kunitconversion)
- libsForQt5.kwallet (libsForQt515.kwallet ,plasma5Packages.kwallet)
- libsForQt5.kwallet-pam (libsForQt515.kwallet-pam ,plasma5Packages.kwallet-pam)
- libsForQt5.kwidgetsaddons (libsForQt515.kwidgetsaddons ,plasma5Packages.kwidgetsaddons)
- libsForQt5.kwindowsystem (libsForQt515.kwindowsystem ,plasma5Packages.kwindowsystem)
- libsForQt5.kwrited (libsForQt515.kwrited ,plasma5Packages.kwrited)
- libsForQt5.oxygen-icons5 (libsForQt515.oxygen-icons5 ,plasma5Packages.oxygen-icons5)
- libsForQt5.phonon (libsForQt515.phonon ,plasma5Packages.phonon)
- libsForQt5.plasma-wayland-protocols (libsForQt515.plasma-wayland-protocols ,plasma5Packages.plasma-wayland-protocols)
- libsForQt5.plasma-workspace-wallpapers (libsForQt515.plasma-workspace-wallpapers ,plasma5Packages.plasma-workspace-wallpapers)
- libsForQt5.polkit-kde-agent (libsForQt515.polkit-kde-agent ,plasma5Packages.polkit-kde-agent)
- libsForQt5.prison (libsForQt515.prison ,plasma5Packages.prison)
- libsForQt5.qqc2-breeze-style (libsForQt515.qqc2-breeze-style ,plasma5Packages.qqc2-breeze-style)
- libsForQt5.qqc2-desktop-style (libsForQt515.qqc2-desktop-style ,plasma5Packages.qqc2-desktop-style)
- libsForQt5.sonnet (libsForQt515.sonnet ,plasma5Packages.sonnet)
- libsForQt512.breeze-grub
- libsForQt512.breeze-plymouth
- libsForQt512.extra-cmake-modules
- libsForQt512.kapidox
- libsForQt512.plasma-wayland-protocols
- libsForQt512.plasma-workspace-wallpapers
- libsForQt514.breeze-grub
- libsForQt514.breeze-plymouth
- libsForQt514.extra-cmake-modules
- libsForQt514.kapidox
- libsForQt514.plasma-wayland-protocols
- libsForQt514.plasma-workspace-wallpapers

  3 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`fdl12` is a deprecated license, please check if project uses `fdl12Plus` or `fdl12Only` and change `meta.license` accordingly.

Near pkgs/desktops/plasma-5/default.nix:95:17:
```
   |
95 |                 license = meta.license or license;
   |                 ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/development/libraries/kde-frameworks/default.nix:93:13:
```
   |
93 |             name = "${name}-${version}";
   |             ^
```
Near pkgs/development/libraries/kde-frameworks/default.nix:94:20:
```
   |
94 |             inherit meta outputs setupHook src version;
   |                    ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`fdl12` is a deprecated license, please check if project uses `fdl12Plus` or `fdl12Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/kde-frameworks/default.nix:86:17:
```
   |
86 |                 license = meta.license or license;
   |                 ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
