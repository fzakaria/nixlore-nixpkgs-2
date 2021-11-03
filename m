From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] Various strictDeps and cross fixes
Date: Wed, 03 Nov 2021 21:04:22 +0000
Message-ID: <142602.c960063239@nixpkgs.nixlore.dev>
In-Reply-To: <142602@nixpkgs.nixlore.dev>
References: <142602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142602#issuecomment-960063239
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

result of
```
nixpkgs-review pr 142602 -p git -p i3 -p sway -p dconf -p gdk-pixbuf -p libgudev -p libnotify -p librsvg -p pango -p wayland -p python3Packages.xpybutil -p gi-docgen -p autogen -p help2man -p itstool -p ghostscript -p libapparmor -p pax-utils -p pulseaudio -p xcbutilxrm -p graphviz -p groff -p opensp -p docbook2x -p perlPackages.X11XCB
```
Result of `nixpkgs-review pr 142602` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  25 packages built:

- autogen
- dconf
- docbook2x
- gdk-pixbuf
- ghostscript
- gi-docgen
- git
- graphviz
- groff
- help2man
- i3
- itstool
- libapparmor
- libgudev
- libnotify
- librsvg
- opensp
- pango
- pax-utils
- perlPackages.X11XCB
- pulseaudio
- python3Packages.xpybutil
- sway
- wayland
- xcbutilxrm
