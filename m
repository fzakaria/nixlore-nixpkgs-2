From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vlc: fix headphones mode; libspatialaudio: init at 0.3.0
Date: Mon, 20 Dec 2021 13:48:44 +0000
Message-ID: <150864.c997939837@nixpkgs.nixlore.dev>
In-Reply-To: <150864@nixpkgs.nixlore.dev>
References: <150864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150864#issuecomment-997939837
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 150864` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- libsForQt512.elisa
- libsForQt512.phonon-backend-vlc
- libsForQt514.elisa
- libsForQt514.phonon-backend-vlc

  1 package failed to build:

- obs-studio-plugins.obs-ndi

  28 packages built:

- arcan.all-wrapped
- arcan.arcan
- arcan.arcan-wrapped
- arcan.durden-wrapped
- arcan.pipeworld-wrapped
- arcan.prio-wrapped
- arcan.xarcan
- kaffeine
- libsForQt5.elisa (libsForQt515.elisa ,plasma5Packages.elisa)
- libsForQt5.phonon-backend-vlc (libsForQt515.phonon-backend-vlc ,plasma5Packages.phonon-backend-vlc)
- libspatialaudio
- libvlc
- megaglest
- minitube
- obs-studio
- obs-studio-plugins.looking-glass-obs
- obs-studio-plugins.obs-gstreamer
- obs-studio-plugins.obs-move-transition
- obs-studio-plugins.obs-multi-rtmp
- obs-studio-plugins.obs-nvfbc
- obs-studio-plugins.obs-websocket
- obs-studio-plugins.wlrobs
- pympress
- python38Packages.python-vlc
- python39Packages.python-vlc
- reaper
- strawberry
- vlc (vlc_qt5)

The `obs-studio-plugins.obs-ndi` compilation failure is caused by the fact that `obs-ndi` is a proprietary package that needs manual download of its source files, and I didn't bother to do, so nothing to do with this PR.
