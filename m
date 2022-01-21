From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome.gdm: 41.0 -> 41.3
Date: Fri, 21 Jan 2022 12:16:23 +0000
Message-ID: <156025.c1018455490@nixpkgs.nixlore.dev>
In-Reply-To: <156025@nixpkgs.nixlore.dev>
References: <156025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156025#issuecomment-1018455490
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/gdm/-/compare/41.0...41.3

We might need to duplicate the udev changes in our module:

https://github.com/NixOS/nixpkgs/blob/23e67cc7fd0d0c7d1569313a30d224bc894b443d/nixos/modules/services/x11/display-managers/gdm.nix#L233-L244

Hate stuff like this.
