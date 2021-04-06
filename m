From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: 0.33 -> 0.33.1 (security fix)
Date: Tue, 06 Apr 2021 03:02:47 +0000
Message-ID: <118639.c813787245@nixpkgs.nixlore.dev>
In-Reply-To: <118639@nixpkgs.nixlore.dev>
References: <118639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118639#issuecomment-813787245
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118639` at ff4e2fa1 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- anki <https://gist.github.com/e57c6ff2166a13e2983fa77bfe04103b>
- ankisyncd <https://gist.github.com/8a5ff8f9efef2ce16b8475d236fdff67>
- mnemosyne <https://gist.github.com/4160d5a5b2e9eb35bb7ed7e479792044>

  1 package skipped due to time constraints:

- plex-mpv-shim

  14 packages built successfully:

- celluloid
- curseradio
- hydrus
- jellyfin-mpv-shim
- jftui
- minitube
- mpc-qt
- mpv-unwrapped
- mpvScripts.mpris
- python38Packages.mpv
- python39Packages.mpv
- qimgv
- somafm-cli
- sublime-music

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 118639` at ff4e2fa1 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- anki <https://gist.github.com/3b2a143cc8a26bfe44c813bec8238897>
- ankisyncd <https://gist.github.com/571fb3e07b722bbd16ee121f062d2486>
- mnemosyne <https://gist.github.com/57b0781d5a182ff90ce54d327f43cf0e>

  2 packages skipped due to time constraints:

- plex-media-player
- plex-mpv-shim

  17 packages built successfully:

- celluloid
- curseradio
- hydrus
- jellyfin-mpv-shim
- jftui
- minitube
- mpc-qt
- mpv
- mpv-unwrapped
- mpvScripts.autoload
- mpvScripts.mpris
- python38Packages.mpv
- python39Packages.mpv
- qimgv
- somafm-cli
- sublime-music
- ytfzf

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
