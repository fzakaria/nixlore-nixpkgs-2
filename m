From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] socat: 1.7.3.4 -> 1.7.4.1
Date: Wed, 13 Jan 2021 07:42:01 +0000
Message-ID: <109124.c759267410@nixpkgs.nixlore.dev>
In-Reply-To: <109124@nixpkgs.nixlore.dev>
References: <109124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109124#issuecomment-759267410
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 109124` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

2 packages marked as broken and skipped:

- libsForQt512.discover
- libsForQt514.discover

  2 packages failed to build and are new build failures:

- pantheon.appcenter: log https://termbin.com/mpnx <https://termbin.com/mpnx>
- python39Packages.powerline: log was empty

23 packages built:

- acme-sh
- dasht
- disnixos
- flatpak
- flatpak-builder
- gnome-builder
- gnome3.gnome-software
- k3s
- plasma5.discover (libsForQt5.discover)
- plasma5.kwallet-pam (libsForQt5.kwallet-pam)
- libsForQt512.kwallet-pam
- libsForQt514.kwallet-pam
- malcontent-ui
- mpvc
- pantheon.sideload
- powerline (python38Packages.powerline)
- python37Packages.powerline
- rabbitmq-server
- socat
- vala-language-server
- vimPlugins.vim-dasht
- xdg-desktop-portal
- xdg-desktop-portal-gtk
