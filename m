From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imlib2: 1.7.2 -> 1.7.3
Date: Tue, 24 Aug 2021 01:21:43 +0000
Message-ID: <135415.c904245015@nixpkgs.nixlore.dev>
In-Reply-To: <135415@nixpkgs.nixlore.dev>
References: <135415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135415#issuecomment-904245015
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135415` at 438dbf31 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages marked as broken and skipped:

- eterm
- jfbview
- odpdown
- termplay
- vdrPlugins.xineliboutput

  1 package failed to build:

- adom <https://gist.github.com/44cf1a3c874d8b4e74a996fee7531226>

  412 packages skipped due to time constraints:

- MIDIVisualizer
- Sylk
- adapta-gtk-theme
- aerc
- ahoviewer
- alarm-clock-applet
- altair
- anki
- anki-bin
- ankisyncd
- ...

  24 packages built successfully:

- alock
- bgs
- colordiff
- dasht
- feh
- fluxbox
- giblib
- gst_all_1.gst-plugins-good
- hsetroot
- imlib2
- imlib2-nox
- imlibsetroot
- libcaca
- openbox
- scrot
- setroot
- ssocr
- sxiv
- tmpmail
- toilet
- w3m (w3m-full)
- wmfs
- xmenu
- xteddy

  1 suggestion:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '@my_libs@' doesn't match anything in file 'imlib2-config.in'
Near pkgs/development/libraries/imlib2/default.nix:48:0:
```
   |
48 |     description = "Image manipulation library";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
