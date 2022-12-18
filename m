From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libva1: fix cross compilation
Date: Sun, 18 Dec 2022 08:44:27 +0000
Message-ID: <206650.c1356739242@nixpkgs.nixlore.dev>
In-Reply-To: <206650@nixpkgs.nixlore.dev>
References: <206650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206650#issuecomment-1356739242
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 206650` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- itch

  12 packages built:

- kodiPackages.steam-launcher
- libva1
- libva1-minimal
- lutris
- minigalaxy
- playonlinux
- protontricks
- steam
- steam-run
- steam-tui
- steamcmd
- xivlauncher

`nix build -L .#pkgsCross.armv7l-hf-multiplatform.libva1` is OK.
