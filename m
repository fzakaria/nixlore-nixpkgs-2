From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: Implement two NixOS options to control the xdg-user-dirs in a better way
Date: Fri, 24 Mar 2023 16:59:17 +0000
Message-ID: <222904.c1483124476@nixpkgs.nixlore.dev>
In-Reply-To: <222904@nixpkgs.nixlore.dev>
References: <222904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222904#issuecomment-1483124476
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can only tell you that it correctly creates `~/.config/user-dirs.dirs` in GNOME and Pantheon (just re-tested both in fresh VMs).

Perhaps there is a bug with Plasma in NixOS but that needs to be brought up with Plasma maintainers.

https://github.com/NixOS/nixpkgs/blob/00766fe9ea6da19a5a44893d3ceac3292b7d6222/nixos/modules/services/x11/desktop-managers/plasma5.nix#L278
