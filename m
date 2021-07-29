From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlc: add srt support
Date: Thu, 29 Jul 2021 10:55:43 +0000
Message-ID: <131866.c889018145@nixpkgs.nixlore.dev>
In-Reply-To: <131866@nixpkgs.nixlore.dev>
References: <131866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131866#issuecomment-889018145
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM although my review is weak as I'm a beginner in Nix.
Enabling SRT support in VLC is nice-to-have, especially for people that needs an equivalent to RTMP which has limitations.

---

Result of `nixpkgs-review pr 131866` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- libsForQt512.elisa
- libsForQt512.phonon-backend-vlc
- libsForQt514.elisa
- tribler

  1 package failed to build:

- obs-studio-plugins.obs-ndi

  25 packages built:

- arcan.arcan
- arcan.arcan-wrapped
- arcan.durden-wrapped
- arcan.everyone-wrapped
- arcan.pipeworld-wrapped
- arcan.prio-wrapped
- arcan.xarcan
- libsForQt5.elisa (libsForQt515.elisa ,plasma5Packages.elisa)
- libsForQt5.phonon-backend-vlc (libsForQt515.phonon-backend-vlc ,plasma5Packages.phonon-backend-vlc)
- libsForQt514.phonon-backend-vlc
- libvlc
- megaglest
- minitube
- obs-studio
- obs-studio-plugins.looking-glass-obs
- obs-studio-plugins.obs-gstreamer
- obs-studio-plugins.obs-move-transition
- obs-studio-plugins.obs-multi-rtmp
- obs-studio-plugins.wlrobs
- pympress
- python38Packages.python-vlc
- python39Packages.python-vlc
- reaper
- strawberry
- vlc (vlc_qt5)
