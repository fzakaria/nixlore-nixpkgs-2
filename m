From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/services/torrent/transmission.nix:_add_th?= =?utf-8?q?e_web_UI_files_to_appa=E2=80=A6?=
Date: Sun, 23 May 2021 18:47:23 +0000
Message-ID: <124179.c846607446@nixpkgs.nixlore.dev>
In-Reply-To: <124179@nixpkgs.nixlore.dev>
References: <124179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124179#issuecomment-846607446
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124179` at f02264af run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- libtransmission
- transmission
- transmission-gtk
- transmission-qt

--------

Result of `nixpkgs-review pr 124179` at f02264af run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- libtransmission
- transmission
- transmission-gtk
- transmission-qt

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/networking/p2p/transmission/default.nix:126:5:
```
    |
126 |     license = lib.licenses.gpl2; # parts are under MIT
    |     ^
```
