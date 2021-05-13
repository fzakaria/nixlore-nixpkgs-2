From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libunique: fix darwin
Date: Thu, 13 May 2021 15:02:56 +0000
Message-ID: <122836.c840621917@nixpkgs.nixlore.dev>
In-Reply-To: <122836@nixpkgs.nixlore.dev>
References: <122836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122836#issuecomment-840621917
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122836` at e6997a09 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages built successfully:

- alarm-clock-applet
- gmpc
- gwyddion
- libunique
- perl530Packages.Gtk2Unique
- perl532Packages.Gtk2Unique
- shutter

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/libunique/default.nix:33:3:
```
   |
33 |   meta = {
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/libunique/default.nix:36:5:
```
   |
36 |     license = lib.licenses.lgpl21;
   |     ^
```
--------

Result of `nixpkgs-review pr 122836` at e6997a09 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages built successfully:

- alarm-clock-applet
- gmpc
- gwyddion
- libunique
- perl530Packages.Gtk2Unique
- perl532Packages.Gtk2Unique
- shutter
