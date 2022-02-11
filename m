From: "mikroskeem" <mikroskeem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add/fix darwin support for various virt-manager dependencies
Date: Fri, 11 Feb 2022 16:11:55 +0000
Message-ID: <152348.c1036373747@nixpkgs.nixlore.dev>
In-Reply-To: <152348@nixpkgs.nixlore.dev>
References: <152348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152348#issuecomment-1036373747
X-GitHub-Login: mikroskeem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yesterday's build:

Result of `nixpkgs-review pr 152348` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- gtkd
- spice-gtk

  11 packages built:

- geany-with-vte
- germinal
- gtk-vnc
- kermit-terminal
- libosinfo
- libvirt-glib
- osinfo-db
- osinfo-db-tools
- termite (termite-unwrapped)
- usbredir
- vte

Also got following build errors: https://gist.github.com/mikroskeem/702cbc7c7de67630c561dbc5122df5c2
