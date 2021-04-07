From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluez: 5.56 -> 5.58
Date: Wed, 07 Apr 2021 21:21:19 +0000
Message-ID: <118746.c815273056@nixpkgs.nixlore.dev>
In-Reply-To: <118746@nixpkgs.nixlore.dev>
References: <118746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118746#issuecomment-815273056
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118746` at a3113f20 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  148 packages marked as broken and skipped:

- apostrophe
- gimpPlugins.exposureBlend
- gimpPlugins.texturize
- glimpsePlugins.exposureBlend
- glimpsePlugins.texturize
- gnokii
- gnome3.gnome-books
- gnome3.gnome-documents
- gnunet-gtk
- libsForQt512.akonadi-calendar
- ...

  15 packages failed to build:

- bluetooth_battery <https://gist.github.com/c4fdb4bb711cf261edab3b5e6f26ed73>
- bluez <https://gist.github.com/bb936cc97b900cb5d2953e98c0b0e5d6> (bluez5)
- linuxPackages.xpadneo <https://gist.github.com/349f7ba6d8b4d62b1c2e38de31dd6c28> (linuxPackages_5_10.xpadneo)
- obex_data_server <https://gist.github.com/7c2146743a316b3a0610e5133a11c9ab>
- obexfs <https://gist.github.com/0820a2c9b8a33dd86495246dc082b16b>
- obexftp <https://gist.github.com/04bd8b0a3aded51966472d5a36a445c3>
- openobex <https://gist.github.com/c7df8691cca777fdac293e13130dbbdb>
- python38Packages.bleak <https://gist.github.com/76c04c0b69ad82559568b8e9b50f98f1>
- python38Packages.bt_proximity <https://gist.github.com/436a7de0d28c2a0bc80fa4fcbf8977d9>
- python38Packages.ds4drv <https://gist.github.com/434f8a4316d87e9680a6b82ead90bf00>
- python38Packages.pybluez <https://gist.github.com/6188a15ac1b9b45abd1d706baba76f3b>
- python38Packages.pyzerproc <https://gist.github.com/375f5bbc11cad066bcb3e6cce1a53b8a>
- ubertooth <https://gist.github.com/5858380ded827ddc9ec3e3f8e0b90de9>
- urserver <https://gist.github.com/76ad6eabb68edd01cadbccfacd379dbf>
- wiiuse <https://gist.github.com/784aa1fb194e9803bc8a5c3ea2d57567>

  727 packages skipped due to time constraints:

- adapta-gtk-theme
- adoptopenjdk-icedtea-web
- almanah
- anydesk
- appgate-sdp
- aravis
- arc-theme
- areca
- arx-libertatis
- asciidoc-full
- ...

  3 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/bluez/default.nix:128:5:
```
    |
128 |     license = with licenses; [ gpl2 lgpl21 ];
    |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/bluez/default.nix:128:5:
```
    |
128 |     license = with licenses; [ gpl2 lgpl21 ];
    |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/os-specific/linux/bluez/default.nix:125:3:
```
    |
125 |   meta = with lib; {
    |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
