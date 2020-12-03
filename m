From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mellowplayer: 3.6.6 -> 3.6.7
Date: Thu, 03 Dec 2020 10:17:03 +0000
Message-ID: <105729.c737833996@nixpkgs.nixlore.dev>
In-Reply-To: <105729@nixpkgs.nixlore.dev>
References: <105729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105729#issuecomment-737833996
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 105729` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- mellowplayer
```
CMake Warning:
  Manually-specified variables were not used by the project:

    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_INSTALL_DOCDIR
    CMAKE_INSTALL_INFODIR
    CMAKE_INSTALL_LIBEXECDIR
    CMAKE_INSTALL_LOCALEDIR
    CMAKE_INSTALL_MANDIR
    CMAKE_INSTALL_OLDINCLUDEDIR
    CMAKE_INSTALL_SBINDIR
    CMAKE_POLICY_DEFAULT_CMP0025


-- Build files have been written to: /tmp/nix-build-MellowPlayer-3.6.7.drv-0/source/build
@nix { "action": "setPhase", "phase": "buildPhase" }
building
build flags: -j4 -l4 SHELL=/nix/store/8r6qgv5ihwkwwa4r4ydjjb0h3hk4viwi-bash-4.4-p23/bin/bash
Scanning dependencies of target qxtglobalshortcut_autogen
Scanning dependencies of target MellowPlayer.Domain_autogen
Scanning dependencies of target translations
[  0%] Automatic MOC for target qxtglobalshortcut
[  1%] Generating MellowPlayer_ar_LB.qm
[  1%] Generating MellowPlayer_ar.qm
[  2%] Automatic MOC for target MellowPlayer.Domain
make[2]: *** [src/main/CMakeFiles/translations.dir/build.make:113: src/main/MellowPlayer_ar.qm] Segmentation fault: 11
make[2]: *** Waiting for unfinished jobs....
make[2]: *** [src/main/CMakeFiles/translations.dir/build.make:117: src/main/MellowPlayer_ar_LB.qm] Segmentation fault: 11
make[1]: *** [CMakeFiles/Makefile2:657: src/main/CMakeFiles/translations.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[  2%] Built target qxtglobalshortcut_autogen
[  2%] Built target MellowPlayer.Domain_autogen
make: *** [Makefile:160: all] Error 2
```
