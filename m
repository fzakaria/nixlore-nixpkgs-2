From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbluray: 1.2.1 -> 1.3.0
Date: Thu, 29 Apr 2021 20:48:34 +0000
Message-ID: <121195.c829585840@nixpkgs.nixlore.dev>
In-Reply-To: <121195@nixpkgs.nixlore.dev>
References: <121195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121195#issuecomment-829585840
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121195` at 7b3f5232 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  13 packages marked as broken and skipped:

- gnome3.gnome-books
- gnome3.gnome-documents
- hydrus
- libsForQt512.elisa
- libsForQt512.kdenlive
- libsForQt512.phonon-backend-vlc
- libsForQt512.soundkonverter
- libsForQt514.elisa
- libsForQt514.kdenlive
- python38Packages.rl-coach
- ...

  167 packages skipped due to time constraints:

- MIDIVisualizer
- adapta-gtk-theme
- almanah
- anki
- ankisyncd
- bubblemail
- calls
- celluloid
- chrome-gnome-shell
- cinnamon.cinnamon-common
- ...

  1 package built successfully:

- libbluray

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/libbluray/default.nix:62:5:
```
   |
62 |     license = licenses.lgpl21;
   |     ^
```
