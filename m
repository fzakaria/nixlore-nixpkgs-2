From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atk: support cross-compilation by disabling introspection
Date: Fri, 21 May 2021 21:24:45 +0000
Message-ID: <123923.c846270848@nixpkgs.nixlore.dev>
In-Reply-To: <123923@nixpkgs.nixlore.dev>
References: <123923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123923#issuecomment-846270848
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123923` at 444cec96 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  697 packages marked as broken and skipped:

- adobe-reader
- adoptopenjdk-hotspot-bin-13
- adoptopenjdk-hotspot-bin-14
- adoptopenjdk-jre-hotspot-bin-13
- adoptopenjdk-jre-hotspot-bin-14
- adoptopenjdk-jre-openj9-bin-13
- adoptopenjdk-jre-openj9-bin-14
- adoptopenjdk-openj9-bin-13
- adoptopenjdk-openj9-bin-14
- agdaPackages.iowa-stdlib
- ...

  4255 packages skipped due to time constraints:

- AusweisApp2
- DisnixWebService
- MIDIVisualizer
- OSCAR
- R
- SDL_mixer
- Sylk
- _1password-gui
- abcl
- abiword
- ...

  26 packages built successfully:

- adoptopenjdk-bin (adoptopenjdk-hotspot-bin-11 ,openjdk11-bootstrap)
- openjdk16-bootstrap (adoptopenjdk-hotspot-bin-15)
- openjdk8-bootstrap (adoptopenjdk-hotspot-bin-8)
- at-spi2-atk
- atk (gnome.atk ,gnome2.atk)
- gnome.gnome-desktop (gnome.gnome_desktop)
- gtk3 (gnome.gtk ,gtk3-x11)
- gtk2 (gnome2.gtk ,gtk2-x11 ,xfce.gtk)
- xfce.libglade (gnome2.libglade)
- gssdp
- gtk-engine-murrine
- gupnp
- gupnp-igd
- libappindicator (libappindicator-gtk3)
- libdbusmenu-gtk3
- libindicator (libindicator-gtk3)
- lilv
- lv2
- openconnect (openconnect_gnutls)
- saleae-logic
- spnavcfg
- sratom
- stoken
- sublime
- tixati
- usbview
