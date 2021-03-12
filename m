From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.gtk+3: add broadwayd to path
Date: Fri, 12 Mar 2021 15:46:32 +0000
Message-ID: <116053.c797573914@nixpkgs.nixlore.dev>
In-Reply-To: <116053@nixpkgs.nixlore.dev>
References: <116053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116053#issuecomment-797573914
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116053` at 2805076e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  432 packages marked as broken and skipped:

- agdaPackages.iowa-stdlib
- aldor
- aqemu
- asymptote
- betaflight-configurator
- cassandra_2_1
- cassandra_2_2
- colmapWithCuda
- devede
- electron_3
- ...

  2917 packages skipped due to time constraints:

- AusweisApp2
- MIDIVisualizer
- R
- abcl
- abiword
- adapta-gtk-theme
- adementary-theme
- adoptopenjdk-hotspot-bin-13
- adoptopenjdk-hotspot-bin-15
- adoptopenjdk-icedtea-web
- ...

  30 packages built successfully:

- adoptopenjdk-bin <https://gist.github.com/fd082abc7cfa3a138950655c9b07a7c9> (adoptopenjdk-hotspot-bin-11 ,openjdk11-bootstrap)
- openjdk15-bootstrap <https://gist.github.com/15153e8a193d53a39fe34a652c647fe7> (adoptopenjdk-hotspot-bin-14)
- openjdk8-bootstrap <https://gist.github.com/fdfbc31494fe4d1b2ebd8d3deadbebff> (adoptopenjdk-hotspot-bin-8)
- appgate-sdp <https://gist.github.com/f585af7526d519821746247a847ce957>
- geoclue2 <https://gist.github.com/9f5b2a365cbb4956cc1cfead4d3f32c2>
- glib-networking <https://gist.github.com/c356d1349fa15bed57c9a4d85a4323b3> (gnome3.glib-networking ,gnome3.glib_networking)
- gnome3.gnome-desktop <https://gist.github.com/9dd9f63a71d0621a97ab54d06e8917d3> (gnome3.gnome_desktop)
- gnome3.gnome-session-ctl <https://gist.github.com/e2888bc91a9f51ad46c2a4d78413f438>
- gtk3 <https://gist.github.com/fe01e05cac3abab642a9458e54e0649b> (gnome3.gtk ,gtk3-x11)
- gssdp <https://gist.github.com/90c47ce132f6231d462c6d257f582628>
- gtkspell3 <https://gist.github.com/71d4f8465a78e678c1546c25ccd55a14>
- gupnp <https://gist.github.com/b305e5b5a9822796fd82253d2f4da7fd>
- gupnp-igd <https://gist.github.com/49dcf96caed4b2640652147d78633790>
- libcanberra-gtk3 <https://gist.github.com/3f8936790df47af55cc6069653dc7a02>
- libdbusmenu-gtk3 <https://gist.github.com/48e7b82c9064aee9aebc1ed6ff3f167c>
- libnice <https://gist.github.com/1da807a7204eb2b13b5913a287970735>
- libproxy <https://gist.github.com/dce7915a39069eb6ee1965b6fd67ed80>
- libwnck3 <https://gist.github.com/81292628c48dc646de267129a2a7b204>
- networkmanager <https://gist.github.com/62b2b572afe35a08fd597e1e555a7218>
- nice-dcv-client <https://gist.github.com/9f7580a5f3d2e64feea55c6abbb536e8>
- openconnect <https://gist.github.com/8708a4856fddfbb9fd4d2f899817d9d0> (openconnect_gnutls)
- pantheon.elementary-icon-theme <https://gist.github.com/8fa534227c725f83bf26b0f3bb1d8631>
- pantheon.granite <https://gist.github.com/713eb0a2d47428e94777e342cedc265f>
- prs <https://gist.github.com/185fa9b6568c8aee1239cd594f3abda7>
- rofi
- stoken <https://gist.github.com/5885e2c96dd92c0ccb728a255200c02f>
- vscode <https://gist.github.com/0570851d792c3d68f0ce8d89fb50e1ed>
- vscode-with-extensions
- xfce.libxfce4util <https://gist.github.com/3cb48111b188d7cafd203b7ed9874044>
- xfce.xfce4-dev-tools <https://gist.github.com/f288a7a5a8df8cee40f55b1994e51805> (xfce.xfce4_dev_tools)

  4 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/libraries/gtk/3.x.nix:69:5:
```
   |
69 |     ./patches/3.0-immodules.cache.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/libraries/gtk/3.x.nix:71:5:
```
   |
71 |     (fetchpatch {
   |     ^
```
- warning: unused-argument

Unused argument: `gmp`.
Near pkgs/development/libraries/gtk/3.x.nix:29:3:
```
   |
29 | , gmp
   |   ^
```
- warning: unused-argument

Unused argument: `x11Support`.
Near pkgs/development/libraries/gtk/3.x.nix:35:3:
```
   |
35 | , x11Support ? stdenv.isLinux
   |   ^
```
