From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some configuration options for gnome not working
Date: Thu, 21 Jan 2021 11:06:56 +0000
Message-ID: <110310.c764558918@nixpkgs.nixlore.dev>
In-Reply-To: <110310@nixpkgs.nixlore.dev>
References: <110310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110310#issuecomment-764558918
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GNOME Software is actually installed by Flatpak module (introduced in https://github.com/NixOS/nixpkgs/pull/101516) so `excludePackages` does not handle it. Maybe it should.

Do not see `services.xserver.desktopManager.xterm.enable` in your config, maybe double check it is disabled using `nixos-option` program. Either way, it should be unrelated to GNOME.
