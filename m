From: "cizra" <cizra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flatpak apps can't launch the default browser
Date: Mon, 20 Nov 2023 08:20:44 +0000
Message-ID: <189851.c1818435966@nixpkgs.nixlore.dev>
In-Reply-To: <189851@nixpkgs.nixlore.dev>
References: <189851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189851#issuecomment-1818435966
X-GitHub-Login: cizra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hydragyrum32 Did you already try
```sh
cat > ~/.config/xdg-desktop-portal/portals.conf <<EOF
[preferred]
# use xdg-desktop-portal-gtk for every portal interface
default=gtk
# except for the xdg-desktop-portal-wlr supplied interfaces
org.freedesktop.impl.portal.Screencast=wlr
org.freedesktop.impl.portal.Screenshot=wlr
EOF
