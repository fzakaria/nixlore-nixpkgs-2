From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virt-manager: support building on darwin
Date: Tue, 16 Feb 2021 13:56:21 +0000
Message-ID: <113306.c779852416@nixpkgs.nixlore.dev>
In-Reply-To: <113306@nixpkgs.nixlore.dev>
References: <113306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113306#issuecomment-779852416
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113306` at b88422cc run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built:

- gnome3.gnome-boxes <https://gist.github.com/05688018ec05472e3da1eee2223191c0>
- libvirt-glib <https://gist.github.com/e89f7b4dac775204ac6c4d16b31200b7>
- virt-manager <https://gist.github.com/865736a24028d1138ecf0fd2e3979c3b>
- virt-viewer <https://gist.github.com/73788c178df876c42afeffe2651a15e4>

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/libvirt-glib/default.nix:25:3:
```
   |
25 |   meta = with lib; {
   |   ^
```
- warning: unused-argument

Unused argument: `glib`.
Near pkgs/applications/virtualization/virt-manager/default.nix:4:30:
```
  |
4 | , gsettings-desktop-schemas, glib, libosinfo, gnome3
  |                              ^
```
--------

Result of `nixpkgs-review pr 113306` at b88422cc run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built:

- gnome3.gnome-boxes <https://gist.github.com/4ea0a7c49dad2e96324e6db2969e9aa8>
- libvirt-glib <https://gist.github.com/f03a202a6605ea0f06702d88c9b077b0>
- virt-manager <https://gist.github.com/3ef298aea0cd3de0afcbdd77b63d0ad7>
- virt-viewer <https://gist.github.com/4731b9c12eb96cbafb36091c6621ac48>

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/libvirt-glib/default.nix:25:3:
```
   |
25 |   meta = with lib; {
   |   ^
```
- warning: unused-argument

Unused argument: `glib`.
Near pkgs/applications/virtualization/virt-manager/default.nix:4:30:
```
  |
4 | , gsettings-desktop-schemas, glib, libosinfo, gnome3
  |                              ^
```
