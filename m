From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] espeak-ng: enable on darwin
Date: Mon, 28 Dec 2020 14:22:51 +0000
Message-ID: <107773.c751728443@nixpkgs.nixlore.dev>
In-Reply-To: <107773@nixpkgs.nixlore.dev>
References: <107773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107773#issuecomment-751728443
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 107773` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages failed to build:

- chromium
- dasher
- orca (gnome3.orca)
- google-chrome
- google-chrome-beta
- google-chrome-dev
- navit
- pantheon.elementary-session-settings
- ungoogled-chromium

  8 packages built:

- direwolf
- espeak (espeak-ng)
- python37Packages.phonemizer
- python38Packages.phonemizer
- python39Packages.phonemizer
- sonic
- speechd
- tts

pango:
```
                   from /nix/store/ry1316g2ngvpxl3xkl3hqa247ylnrpzx-gtk+-2.24.32-dev/include/gtk-2.0/gtk/gtk.h:32,                                                                                             from /build/source/navit/graphics/gtk_drawing_area/graphics_gtk_drawing_area.c:26:                                                                                         /nix/store/ya6lha1sjcx7yirapnr0dkbb6iqhdqci-pango-1.47.0-dev/include/pango-1.0/pango/pango-coverage.h:28:10: fatal error: hb.h: No such file or directory                                      28 | #include <hb.h>
```
