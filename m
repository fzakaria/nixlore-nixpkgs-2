From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osinfo-db: 20210215 -> 20210312
Date: Sun, 14 Mar 2021 19:37:59 +0000
Message-ID: <116337.c798966524@nixpkgs.nixlore.dev>
In-Reply-To: <116337@nixpkgs.nixlore.dev>
References: <116337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116337#issuecomment-798966524
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116337` at 332926ce run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- gnome3.gnome-books
- gnome3.gnome-documents

  1 package failed to build (new failures):

- virt-manager <https://gist.github.com/5a7a8030386f417ae1770522daa5c95f>

  11 packages skipped due to time constraints:

- gnome-photos (gnome3.gnome-photos)
- gnome3.file-roller
- gnome3.gnome-boxes
- gnome3.gnome-control-center (gnome3.gnome_control_center)
- gnome3.gnome-terminal (gnome3.gnome_terminal)
- gnome3.gnome-user-share
- gnome3.nautilus
- gnome3.nautilus-python
- tracker-miners (gnome3.tracker-miners)
- kgx
- ...

  2 packages built successfully:

- libosinfo <https://gist.github.com/7119cf853a4d7fd906a3254df65b1b7b>
- osinfo-db <https://gist.github.com/40b369e742ca8477275c55ee53750b57>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/data/misc/osinfo-db/default.nix:16:3:
```
   |
16 |   installPhase = ''
   |   ^
```
