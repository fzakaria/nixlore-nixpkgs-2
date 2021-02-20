From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osinfo-db: 20210202 -> 20210215
Date: Sat, 20 Feb 2021 00:55:10 +0000
Message-ID: <113739.c782484952@nixpkgs.nixlore.dev>
In-Reply-To: <113739@nixpkgs.nixlore.dev>
References: <113739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113739#issuecomment-782484952
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113739` at 57531324 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- gnome3.gnome-books
- gnome3.gnome-documents

  13 packages built:

- gnome-photos <https://gist.github.com/125a99c32efe163b3958bda1f932e89d> (gnome3.gnome-photos)
- gnome3.file-roller <https://gist.github.com/b4fc1dc2d1f30dfdade98e8930ab25c5>
- gnome3.gnome-boxes <https://gist.github.com/d0eddb8babcefd678875f4fcab447b95>
- gnome3.gnome-control-center <https://gist.github.com/29c3a19bd9edbc125099fe811680c16e> (gnome3.gnome_control_center)
- gnome3.gnome-terminal <https://gist.github.com/8a839eafad4c1d0368310a095d5e0276> (gnome3.gnome_terminal)
- gnome3.gnome-user-share <https://gist.github.com/816ca8753282584afb4a0036fc4fa760>
- gnome3.nautilus <https://gist.github.com/9fc9ee617ee4df48ae6535e62a554c3b>
- gnome3.nautilus-python <https://gist.github.com/ed9733ace0fa6728b1e13d76eda38320>
- tracker-miners <https://gist.github.com/fcba278e128cc6334c33e8cd36ad9930> (gnome3.tracker-miners)
- libosinfo <https://gist.github.com/c1077fde9aec637554fe86d289c44346>
- osinfo-db <https://gist.github.com/073c3b1edb68134652b766c4513156f0>
- pantheon.extra-elementary-contracts <https://gist.github.com/f4ff852a53a663b3d656e06c109b9b00>
- virt-manager <https://gist.github.com/466aa5f8de2c4cb8cb0d9aa53fe86b7f>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/data/misc/osinfo-db/default.nix:16:3:
```
   |
16 |   installPhase = ''
   |   ^
```
