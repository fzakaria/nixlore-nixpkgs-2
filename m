From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxkbcommon: 1.0.3 -> 1.1.0
Date: Thu, 11 Mar 2021 16:27:20 +0000
Message-ID: <115953.c796863924@nixpkgs.nixlore.dev>
In-Reply-To: <115953@nixpkgs.nixlore.dev>
References: <115953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115953#issuecomment-796863924
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115953` at 9bee1009 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  460 packages marked as broken and skipped:

- agdaPackages.iowa-stdlib
- aldor
- aqemu
- atom-beta
- avxsynth
- cassandra_2_1
- cassandra_2_2
- electron_3
- electron_4
- electron_5
- ...

  2 packages still failed to build (pre-existing failures on hydra):

- sunvox <https://gist.github.com/5d9092eee96c87b515bfcade9c2ba00f>
- sm64ex <https://gist.github.com/31004278585dc6af88cb3b85c04706bd>

  4510 packages skipped due to time constraints:

- AusweisApp2
- MIDIVisualizer
- OSCAR
- R
- SDL2_gfx
- SDL2_mixer
- SDL2_net
- SDL_gpu
- Sylk
- _1oom
- ...

  22 packages built successfully:

- SDL2 <https://gist.github.com/778f319b3355d4f9f75cf25461a99c57>
- SDL2_image <https://gist.github.com/4845f15249e6a4363a46cdefd65b9ecb>
- SDL2_ttf <https://gist.github.com/ab334c814f8177d63db873d0a151093c>
- adoptopenjdk-bin <https://gist.github.com/c84627b95ee0ac882bf41d192eacf405> (adoptopenjdk-hotspot-bin-11 ,openjdk11-bootstrap)
- openjdk15-bootstrap <https://gist.github.com/02dfe133dc94be242514d36563174a2f> (adoptopenjdk-hotspot-bin-14)
- openjdk8-bootstrap <https://gist.github.com/3515a5363f9abca517c136aeb01eb958> (adoptopenjdk-hotspot-bin-8)
- gnome3.gnome-desktop <https://gist.github.com/755211f909277262d9e9454103ab7d9a> (gnome3.gnome_desktop)
- gtk3 <https://gist.github.com/cfa3697aa066b899992c70cc823b7627> (gnome3.gtk ,gtk3-x11)
- gssdp <https://gist.github.com/f9b22a37184b37fc9b5ea9368234a157>
- gupnp <https://gist.github.com/dddea897d228f1a0328e4afc12fac839>
- gupnp-igd <https://gist.github.com/6cb35d5efc5ced2ea79445c80dcc4ddc>
- libappindicator <https://gist.github.com/2085f6d848ab830e1566ca5b8fa810d6> (libappindicator-gtk3)
- libcanberra-gtk3 <https://gist.github.com/f953741a8884e703bc5d6b96eaa77dc0>
- libdbusmenu-gtk3 <https://gist.github.com/98f829fc6e56ba2016f04ebbad6ee37f>
- libindicator <https://gist.github.com/00ec4113a73c36a269e2eb18822e08e5> (libindicator-gtk3)
- libnice <https://gist.github.com/1a0ec54dcb6d8fc0ab61f8a4a07b490c>
- libxkbcommon <https://gist.github.com/00ce186a11c5e05ce5381304f81d12fb> (libxkbcommon_8)
- openconnect <https://gist.github.com/8bc851f1561c8743f37c87ed7bb0b4c9> (openconnect_gnutls)
- qrencode <https://gist.github.com/1513cf9f33f8d43c76362257ea2be99d>
- smpeg2 <https://gist.github.com/23bcbb6387a36eab54446d14b0ed19d0>
- stoken <https://gist.github.com/c8344755e8ebfe6a3bf72c31557ad231>
- xdotool <https://gist.github.com/636974274b478e9cfb6c884766054266>

--------

Result of `nixpkgs-review pr 115953` at 9bee1009 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  499 packages marked as broken and skipped:

- agdaPackages.iowa-stdlib
- aldor
- aqemu
- asymptote
- avxsynth
- betaflight-configurator
- blastem
- cassandra_2_1
- cassandra_2_2
- colmapWithCuda
- ...

  3449 packages skipped due to time constraints:

- AusweisApp2
- MIDIVisualizer
- R
- SDL2_gfx
- SDL2_mixer
- SDL2_net
- SDL_gpu
- _1oom
- _20kly
- _90secondportraits
- ...

  23 packages built successfully:

- SDL2 <https://gist.github.com/ddf10cfe948e26faa5020f4e68306a43>
- SDL2_image <https://gist.github.com/36b3fb7917dfc47f5cdae2b532559fd3>
- SDL2_ttf <https://gist.github.com/1c5bdf3758805027beabc3d8fe7404cf>
- adoptopenjdk-bin <https://gist.github.com/2bf7b0bc93c5ad05333cf7954831aaac> (adoptopenjdk-hotspot-bin-11 ,openjdk11-bootstrap)
- openjdk15-bootstrap <https://gist.github.com/4775cdf4d6b48e7aa9fbe9c8cadf437b> (adoptopenjdk-hotspot-bin-14)
- openjdk8-bootstrap <https://gist.github.com/f65be67c75429a53caee9879a352a931> (adoptopenjdk-hotspot-bin-8)
- appstream-glib <https://gist.github.com/99cb9edec33b6a8df72eb9ecd826a69c>
- gnome3.gnome-desktop <https://gist.github.com/e79722f6ea1e23d55e52f9aee7c9790b> (gnome3.gnome_desktop)
- gtk3 <https://gist.github.com/2bf1a406991c8bd70232a986a33dc8d7> (gnome3.gtk ,gtk3-x11)
- gssdp <https://gist.github.com/55f5d906325e0cf22d4e926c3c73613a>
- gtkspell3 <https://gist.github.com/9fc7bebcda052cd0d0e461776622ae20>
- gupnp <https://gist.github.com/fb6d535a5f2bc411322d232688a6ac68>
- gupnp-igd <https://gist.github.com/b856ee85ae2ab1a9d1832ca6d7a0e013>
- libcanberra-gtk3 <https://gist.github.com/d113ac83ab5d8bac1e609b2b05e8bba9>
- libdbusmenu-gtk3 <https://gist.github.com/ad4e6c60940f2a103b0120691acf612c>
- libindicator <https://gist.github.com/02b5672d7b7877a1d588a914e2fa441a> (libindicator-gtk3)
- libnice <https://gist.github.com/370b10e3bf54b8f32afb0884be574728>
- libwnck3 <https://gist.github.com/73746b47ff5afedc11a4d41f3530d8f0>
- libxkbcommon <https://gist.github.com/d0670fbac4165cc4351aeadb142f3f4f> (libxkbcommon_8)
- openconnect <https://gist.github.com/b2cf7cbed31dcc254732c821af1f2eeb> (openconnect_gnutls)
- qrencode <https://gist.github.com/abae06ada0974b1016d7d7043a995165>
- stoken <https://gist.github.com/e4cca540543a19e67a0d131c8cd5ae43>
- xdotool <https://gist.github.com/4831a9a8f59f7d465b1cedf50e2926f6>
