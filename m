From: "nova-nowiz" <nova-nowiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: MellowPlayer crashing on startup
Date: Sat, 31 Oct 2020 09:26:46 +0000
Message-ID: <102214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102214
X-GitHub-Login: nova-nowiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
@kalbasit MellowPlayer launches but crashes instantly

### Steps to reproduce
1. open MellowPlayer
2. It crashes:
```
libGL error: MESA-LOADER: failed to open radeonsi (search paths /run/opengl-driver/lib/dri)
libGL error: failed to load driver: radeonsi
libGL error: MESA-LOADER: failed to open radeonsi (search paths /run/opengl-driver/lib/dri)
libGL error: failed to load driver: radeonsi
libGL error: MESA-LOADER: failed to open swrast (search paths /run/opengl-driver/lib/dri)
libGL error: failed to load driver: swrast
[W] [6163] [2020-10-31 10-21-43:439619] [main] ****************************** Starting ***************************************
[W] [6163] [2020-10-31 10-21-43:439653] [main] MellowPlayer 3.6.6.0 - Built on Jan  1 1980 at 00:00:00 (GCC 9.3.0, 64 bit) with Qt 5.14.2
[I] [6163] [2020-10-31 10-21-43:439662] [main] Log directory: /home/narice/.local/share/MellowPlayer/MellowPlayer3/Logs/
[I] [6163] [2020-10-31 10-21-43:439674] [main] Args: [/home/narice/.nix-profile/bin/MellowPlayer]
[I] [6163] [2020-10-31 10-21-43:439679] [main] Working directory: /nix/store/p9a9a10aaiilfxy0iw9ab79pjn5lv84y-MellowPlayer-3.6.6/bin
[I] [6163] [2020-10-31 10-21-43:439685] [main] Chromium flags:  --disable-features=MediaSessionService
[I] [6163] [2020-10-31 10-21-43:439924] [SettingsStore] Settings file: /home/narice/.config/MellowPlayer/MellowPlayer3.conf
[W] [6163] [2020-10-31 10-21-43:567638] [qt] QGLXContext: Failed to create dummy context
[W] [6163] [2020-10-31 10-21-43:567737] [qt] WebEngineContext used before QtWebEngine::initialize() or OpenGL context creation failed.

DevTools listening on ws://127.0.0.1:4242/devtools/browser/070e57d9-9fed-4cfa-a069-96c81d37caa5
[I] [6163] [2020-10-31 10-21-43:620714] [SingleInstanceCheckup] Lock file: /home/narice/.local/share/MellowPlayer/MellowPlayer3/single-instance.lock
[I] [6163] [2020-10-31 10-21-43:726744] [qt] Translation successfully loaded:  "en_US"
[I] [6163] [2020-10-31 10-21-43:726768] [qt] Available translations:
[I] [6163] [2020-10-31 10-21-43:726896] [qt]   -  ":/MellowPlayer/Translations/MellowPlayer_sr_BA@latin.qm"
[I] [6163] [2020-10-31 10-21-43:726922] [qt]   -  ":/MellowPlayer/Translations/MellowPlayer_pt_BR.qm"
[I] [6163] [2020-10-31 10-21-43:726935] [qt]   -  ":/MellowPlayer/Translations/MellowPlayer_it_IT.qm"
[I] [6163] [2020-10-31 10-21-43:726945] [qt]   -  ":/MellowPlayer/Translations/MellowPlayer_fa_IR.qm"
[I] [6163] [2020-10-31 10-21-43:726963] [qt]   -  ":/MellowPlayer/Translations/MellowPlayer_fr.qm"
[I] [6163] [2020-10-31 10-21-43:726982] [qt]   -  ":/MellowPlayer/Translations/MellowPlayer_fi.qm"
[I] [6163] [2020-10-31 10-21-43:727000] [qt]   -  ":/MellowPlayer/Translations/MellowPlayer_es.qm"
[I] [6163] [2020-10-31 10-21-43:727009] [qt]   -  ":/MellowPlayer/Translations/MellowPlayer_hu.qm"
[I] [6163] [2020-10-31 10-21-43:727027] [qt]   -  ":/MellowPlayer/Translations/MellowPlayer_ca.qm"
[I] [6163] [2020-10-31 10-21-43:727045] [qt]   -  ":/MellowPlayer/Translations/MellowPlayer_ar.qm"
[I] [6163] [2020-10-31 10-21-43:727054] [qt]   -  ":/MellowPlayer/Translations/MellowPlayer_el.qm"
[I] [6163] [2020-10-31 10-21-43:727063] [qt]   -  ":/MellowPlayer/Translations/MellowPlayer_de.qm"
[I] [6163] [2020-10-31 10-21-43:727072] [qt]   -  ":/MellowPlayer/Translations/MellowPlayer_da.qm"
[I] [6163] [2020-10-31 10-21-43:727081] [qt]   -  ":/MellowPlayer/Translations/MellowPlayer_en.qm"
[I] [6163] [2020-10-31 10-21-43:727090] [qt]   -  ":/MellowPlayer/Translations/MellowPlayer_ru.qm"
[I] [6163] [2020-10-31 10-21-43:727099] [qt]   -  ":/MellowPlayer/Translations/MellowPlayer_ar_LB.qm"
[I] [6163] [2020-10-31 10-21-43:727107] [qt]   -  ":/MellowPlayer/Translations/MellowPlayer_sr_RS.qm"
[C] [6163] [2020-10-31 10-21-44:379175] [qt] Failed to create OpenGL context for format QSurfaceFormat(version 2.0, options QFlags<QSurfaceFormat::FormatOption>(), depthBufferSize 24, redBufferSize -1, greenBufferSize -1, blueBufferSize -1, alphaBufferSize -1, stencilBufferSize 8, samples -1, swapBehavior QSurfaceFormat::DoubleBuffer, swapInterval 1, colorSpace QSurfaceFormat::DefaultColorSpace, profile  QSurfaceFormat::NoProfile)
[1]    6163 IOT instruction (core dumped)  MellowPlayer
```
## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.72, NixOS, 21.03pre249162.1dc37370c48 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.8`
 - channels(narice): `"home-manager, nixpkgs-21.03pre249617.ebe09a7ccc6"`
 - channels(root): `"nixos-21.03pre249162.1dc37370c48, musnix"`
 - nixpkgs: `/home/narice/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/102214
