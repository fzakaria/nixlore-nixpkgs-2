From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upgrade llvmPackageLatest from 11 to 12
Date: Tue, 22 Jun 2021 21:24:15 +0000
Message-ID: <127828.c866344503@nixpkgs.nixlore.dev>
In-Reply-To: <127828@nixpkgs.nixlore.dev>
References: <127828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127828#issuecomment-866344503
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 127828` at 4c29b583 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  16 packages marked as broken and skipped:

- asymptote
- electron_3
- electron_4
- electron_5
- exodus
- forge
- gtkd
- plover.stable
- qemu_xen
- qemu_xen-light
- qemu_xen_4_10
- qemu_xen_4_10-light
- rocm-opencl-icd
- rocm-opencl-runtime
- spotifywm
- tilix

  800 packages skipped due to time constraints:

- adapta-gtk-theme
- akira-unstable
- almanah
- alpine-make-vm-image
- alttab
- amtk
- anbox
- anki
- ankisyncd
- apostrophe
- ...

  16 packages built successfully:

- appgate-sdp
- avocode
- cardboard
- egl-wayland
- electron (electron_13)
- electron_10
- electron_7
- electron_8
- electron_9
- llvmPackages_latest.llvm (llvmPackages_latest.libllvm)
- llvmPackages_latest.libunwind
- mesa
- python39Packages.pyside
- virglrenderer
- vscode
- xwayland

--------

Result of `nixpkgs-review pr 127828` at 4c29b583 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- electron_3
- electron_4
- electron_5
- linuxPackages_hardkernel_4_14.virtualbox
- linuxPackages_hardkernel_latest.virtualbox
- obinskit
- plover.stable
- vdrPlugins.vaapidevice

  1 package failed to build:

- termius <https://gist.github.com/e6ef96184df04d5674c72a937e0b792a>

  1023 packages skipped due to time constraints:

- Sylk
- adapta-gtk-theme
- akira-unstable
- almanah
- alpine-make-vm-image
- altair
- alttab
- amtk
- anbox
- anki
- ...

  30 packages built successfully:

- _1password-gui
- appgate-sdp
- avocode
- azuredatastudio
- blur-effect
- cardboard
- egl-wayland
- electron (electron_13)
- electron_10
- electron_11
- electron_12
- electron_6
- electron_7
- electron_8
- electron_9
- enpass
- exodus
- gitkraken
- gitter
- llvmPackages_latest.llvm (llvmPackages_latest.libllvm)
- mesa
- postman
- primusLib
- python39Packages.pyside
- skypeforlinux
- teams
- virglrenderer
- vivaldi
- vscode
- xwayland

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
