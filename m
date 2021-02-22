From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/plymouth: use bgrt theme
Date: Mon, 22 Feb 2021 14:18:30 +0000
Message-ID: <114000.c783407304@nixpkgs.nixlore.dev>
In-Reply-To: <114000@nixpkgs.nixlore.dev>
References: <114000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114000#issuecomment-783407304
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114000` at feb0443e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- xmonad_log_applet

  26 packages built:

- adapta-gtk-theme <https://gist.github.com/8f6c8448ba32c9f256984134c2318658>
- chrome-gnome-shell <https://gist.github.com/e5f2e95a505205a8a6319e768f5a767e>
- gnome3.gdm <https://gist.github.com/a3f8f228d186f55e03c291115b635f0c>
- gnome3.gnome-applets <https://gist.github.com/f76afb2684c8b31e7856ee6b20674005>
- gnome3.gnome-flashback <https://gist.github.com/b2ffada48a882253a413a02afe032e2b>
- gnome3.gnome-initial-setup <https://gist.github.com/9330399ed02c4d7bd84e64052d8c4f9f>
- gnome3.gnome-panel <https://gist.github.com/d72263c8502d62176a49763b50a07cf4>
- gnome3.gnome-session <https://gist.github.com/ab840df83be6df05fc974e5759aa910b> (gnome3.gnome_session)
- gnome3.gnome-shell <https://gist.github.com/18b1a53b28fc3b865c525a737b1f042e> (gnome3.gnome_shell)
- gnome3.gnome-terminal <https://gist.github.com/7c6ffc87c2e618b8852e511d32a9842e> (gnome3.gnome_terminal)
- gnome3.gnome-tweaks <https://gist.github.com/2d138f39179dfcc13ce498cc3e982bdd> (gnome3.gnome-tweak-tool)
- gnome3.pomodoro <https://gist.github.com/bdd37ba967fedab06341bfc15d5f90a3>
- gnomeExtensions.easyScreenCast <https://gist.github.com/3e7a32e3c3f316766d87853c5d1fe68a>
- gnomeExtensions.gsconnect <https://gist.github.com/86a912857a211a79f17e6b0f690de6ef>
- libsForQt5.breeze-plymouth <https://gist.github.com/4c8eab66000a8a9fcd11be59a0ff7016> (libsForQt515.breeze-plymouth ,plasma5Packages.breeze-plymouth)
- libsForQt512.breeze-plymouth <https://gist.github.com/fa0b68faabaccd07d2b77528e6c1394b>
- libsForQt514.breeze-plymouth <https://gist.github.com/fadc9efb2d045cc753035c12f3b77145>
- lightdm <https://gist.github.com/b9f1933ddeb0c50d1c4efeeb1e81875f>
- lightdm-enso-os-greeter <https://gist.github.com/b4e0c294132abb04daafb0052b4736cd>
- lightdm-mini-greeter <https://gist.github.com/1632e79410496192aaf55987ee1cab52>
- lightdm-tiny-greeter <https://gist.github.com/ccb1f56ab176a11cabeff9d280dcfc31>
- lightdm_gtk_greeter <https://gist.github.com/1252895c9fd544e70669e210b2687dc9>
- lightdm_qt <https://gist.github.com/2b9ee75cdccb45e6ea740dae31eb8df3>
- pantheon.elementary-greeter <https://gist.github.com/a2809dca3e07b14a135a2d4555b8955e>
- pantheon.elementary-session-settings <https://gist.github.com/ff03d7044a5cf383ceebbb4e888ea207>
- plymouth <https://gist.github.com/aa6069cbbfff782e0ccbb647198115fb>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/plymouth/default.nix:115:5:
```
    |
115 |     license = licenses.gpl2;
    |     ^
```
--------

Result of `nixpkgs-review pr 114000` at feb0443e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- xmonad_log_applet

  27 packages built:

- adapta-gtk-theme <https://gist.github.com/248a1a939cf008b37daeed1e625dcabd>
- chrome-gnome-shell <https://gist.github.com/d872a77cb495d65de202d71044694ab7>
- gnome3.gdm <https://gist.github.com/8cddc68302beb9b38a846cfc2baf3ffe>
- gnome3.gnome-applets <https://gist.github.com/2e4355d28269396465daf4f23e6d6443>
- gnome3.gnome-flashback <https://gist.github.com/31400eb67791a1ef72d973dda00ed320>
- gnome3.gnome-initial-setup <https://gist.github.com/f1d444c678034fc8fe29d4a059a5a1c6>
- gnome3.gnome-panel <https://gist.github.com/777dbacfbed9e22d745db87476291b89>
- gnome3.gnome-session <https://gist.github.com/529603b11c93ef7e60b13e1a22081bff> (gnome3.gnome_session)
- gnome3.gnome-shell <https://gist.github.com/8d4473dd64a8fcbf74b7cd3812da6260> (gnome3.gnome_shell)
- gnome3.gnome-terminal <https://gist.github.com/3410f8e3fe87e8d38298630e8bb200eb> (gnome3.gnome_terminal)
- gnome3.gnome-tweaks <https://gist.github.com/820c01395e3f7b580936fa915db4859f> (gnome3.gnome-tweak-tool)
- gnome3.pomodoro <https://gist.github.com/43f48902ea248555b6f28409e18ce9b8>
- gnomeExtensions.easyScreenCast <https://gist.github.com/481cb56b2d63c72939b3be81a926f374>
- gnomeExtensions.gsconnect <https://gist.github.com/b3657b0e8eb5a903107d84d3c7f02414>
- gnomeExtensions.night-theme-switcher <https://gist.github.com/a404c841f45730b2cf302dad840397c4>
- libsForQt5.breeze-plymouth <https://gist.github.com/ac9caa27dcf7e565d7bd1aabafa68919> (libsForQt515.breeze-plymouth ,plasma5Packages.breeze-plymouth)
- libsForQt512.breeze-plymouth <https://gist.github.com/a26034d4e770e8981b19c0d950511453>
- libsForQt514.breeze-plymouth <https://gist.github.com/3d0f7e61ff95304a2f38d433153bc76d>
- lightdm <https://gist.github.com/76cc52a0043c3ff4e28ab387512a2178>
- lightdm-enso-os-greeter <https://gist.github.com/dc848ab08251c4727beacd512c11f0d8>
- lightdm-mini-greeter <https://gist.github.com/46ca62e564a89aac562ee214d5e8bef8>
- lightdm-tiny-greeter <https://gist.github.com/42a5216c61a288c6dd49cbfcb614a5b6>
- lightdm_gtk_greeter <https://gist.github.com/eff3690d60cb7776a5aff6e02e22cbd9>
- lightdm_qt <https://gist.github.com/1c33c4389e2a96e9410d0e73b7199112>
- pantheon.elementary-greeter <https://gist.github.com/e80f079b692e1ba38c2d3ed3b30d32da>
- pantheon.elementary-session-settings <https://gist.github.com/219bb6f38671e34fe48dec4073b00f07>
- plymouth <https://gist.github.com/47e246930f0b550bfdc0c3153bc8aca0>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/plymouth/default.nix:115:5:
```
    |
115 |     license = licenses.gpl2;
    |     ^
```
