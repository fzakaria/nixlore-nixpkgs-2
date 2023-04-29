From: "takov751" <takov751@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] obs-studio-plugins.obs-scale-to-sound: init at 1.2.2
Date: Sat, 29 Apr 2023 04:19:36 +0000
Message-ID: <228841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228841
X-GitHub-Login: takov751
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes
A plugin for OBS Studio that adds a filter which makes a source scale based on the audio levels of any audio source you choose

https://github.com/dimtpap/obs-scale-to-sound
```

├── lib
│   └── obs-plugins
│       ├── advanced-scene-switcher-lib.so -> advanced-scene-switcher-lib.so.1
│       ├── advanced-scene-switcher-lib.so.1
│       ├── advanced-scene-switcher.so
│       └── adv-ss-plugins
│           └── advanced-scene-switcher-opencv.so
├── obs-plugins
└── share
    └── obs
        └── obs-plugins
            └── advanced-scene-switcher
                ├── locale
                │   ├── de-DE.ini
                │   ├── en-US.ini
                │   ├── es-ES.ini
                │   ├── ru-RU.ini
                │   ├── tr-TR.ini
                │   └── zh-CN.ini
                └── res
                    ├── cascadeClassifiers
                    │   ├── haarcascade_eye_tree_eyeglasses.xml
                    │   ├── haarcascade_eye.xml
                    │   ├── haarcascade_frontalface_alt2.xml
                    │   ├── haarcascade_frontalface_alt_tree.xml
                    │   ├── haarcascade_frontalface_alt.xml
                    │   ├── haarcascade_frontalface_default.xml
                    │   ├── haarcascade_fullbody.xml
                    │   ├── haarcascade_lefteye_2splits.xml
                    │   ├── haarcascade_lowerbody.xml
                    │   ├── haarcascade_profileface.xml
                    │   ├── haarcascade_righteye_2splits.xml
                    │   └── haarcascade_upperbody.xml
                    └── time.svg
```
###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/228841
base-commit: 373e9eb4c42b2fc0611d794de5ea715a35d72393
