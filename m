From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild: run activation inside systemd-run
Date: Mon, 02 Oct 2023 12:22:54 +0000
Message-ID: <258571.c1742917477@nixpkgs.nixlore.dev>
In-Reply-To: <258571@nixpkgs.nixlore.dev>
References: <258571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258571#issuecomment-1742917477
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nixos-enter` a system and try to `nixos-rebuild boot`

`nixos-enter --root /` followed by a `nixos-rebuild {boot,switch}` seems to work fine (and checked `nixos-rebuild` is still using my changes).

Also checked `journalctl -u nixos-rebuild-switch-to-configuration` inside the chroot and it correctly logs out the execution.
